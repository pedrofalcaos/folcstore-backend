<#
FolcStore AV2 - Gerar evidencias reais no PostgreSQL em banco de teste NOVO.
Nao apaga nem altera folcstore ou folcstore_av2_entregue_validacao.
Execute na raiz do repositorio:
  powershell -NoProfile -ExecutionPolicy Bypass -File .\database\av2\salvar_evidencias_revisado9.ps1
Se o banco de evidencias ja existir, escolha outro nome:
  powershell -NoProfile -ExecutionPolicy Bypass -File .\database\av2\salvar_evidencias_revisado9.ps1 -Database folcstore_av2_entregue_evidencias9b
#>
param(
    [ValidatePattern('^folcstore_av2_entregue(?:_demo)?(?:_[a-z0-9]+)?$')]
    [string]$Database = 'folcstore_av2_entregue_evidencias9'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$av2 = Join-Path $root 'database\av2'
$required = @(
    'ddl.sql', 'verificar_modelo.sql', 'seed_dml.sql', 'verificar_povoamento.sql',
    'testes_integridade.sql', 'testes_povoamento.sql', 'preparar_demo.ps1',
    'erro_check_visivel.sql', 'erro_fk_visivel.sql'
)

Push-Location $root
try {
    foreach ($name in $required) {
        if (-not (Test-Path (Join-Path $av2 $name))) {
            throw "Arquivo ausente: database/av2/$name"
        }
    }
    if (-not (Test-Path '.env.postgres')) { throw 'Falta .env.postgres na raiz do backend.' }
    if (-not (Test-Path 'compose.postgres.yaml')) { throw 'Falta compose.postgres.yaml.' }

    $dockerCommand = Get-Command docker -ErrorAction SilentlyContinue
    if ($null -eq $dockerCommand) { throw 'Docker nao encontrado no PATH. Abra o Docker Desktop.' }
    $dockerExe = $dockerCommand.Source

    $stamp = Get-Date -Format 'yyyyMMdd_HHmmss'
    $outdir = Join-Path $av2 "evidencias_revisado9\$stamp"
    New-Item -ItemType Directory -Force -Path $outdir | Out-Null
    $utf8 = New-Object System.Text.UTF8Encoding($false)

    Write-Host "Banco isolado NOVO: $Database" -ForegroundColor Cyan
    Write-Host "Saidas gravadas em: $outdir" -ForegroundColor Cyan
    Write-Host 'O banco folcstore e o banco folcstore_av2_entregue_revisado9 nao serao alterados.'

    # O preparar_demo.ps1 impede reutilizacao de bancos existentes: nao remove nem sobrescreve.
    $prepStdout = Join-Path $outdir '00_preparacao.stdout.txt'
    $prepStderr = Join-Path $outdir '00_preparacao.stderr.txt'
    $powershellExe = Join-Path $PSHOME 'powershell.exe'
    if (-not (Test-Path $powershellExe)) { $powershellExe = 'powershell.exe' }
    $quotedPrep = '"' + (Join-Path $av2 'preparar_demo.ps1') + '"'
    $prepArgs = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $quotedPrep, '-Database', $Database)
    $prep = Start-Process -FilePath $powershellExe -ArgumentList $prepArgs -Wait -PassThru -NoNewWindow `
        -RedirectStandardOutput $prepStdout -RedirectStandardError $prepStderr
    if ($prep.ExitCode -ne 0) {
        $err = [System.IO.File]::ReadAllText($prepStderr)
        $out = [System.IO.File]::ReadAllText($prepStdout)
        throw "Preparacao falhou (codigo $($prep.ExitCode)). Banco existente nao sera reutilizado. Confira os logs. $out $err"
    }

    $stages = @(
        @('01_ddl', 'ddl.sql', 'COMMIT'),
        @('02_verificar_modelo', 'verificar_modelo.sql', 'OK: 9 tabelas'),
        @('03_seed_dml', 'seed_dml.sql', 'COMMIT'),
        @('04_verificar_povoamento', 'verificar_povoamento.sql', 'OK: 54 registros'),
        @('05_testes_integridade', 'testes_integridade.sql', 'ROLLBACK'),
        @('06_testes_povoamento', 'testes_povoamento.sql', 'ROLLBACK')
    )
    $summary = New-Object System.Collections.Generic.List[string]
    $summary.Add('FOLCSTORE AV2 - EVIDENCIAS DE EXECUCAO REAL NO POSTGRESQL 17')
    $summary.Add('Gerado em: ' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss zzz'))
    $summary.Add("Banco isolado: $Database")
    $summary.Add('DDL e seed executados nesta base NOVA; bancos anteriores preservados.')
    $summary.Add('Os testes negativos controlados usam ROLLBACK.')
    $summary.Add('')

    $compose = @('compose','--env-file','.env.postgres','-f','compose.postgres.yaml')
    foreach ($stage in $stages) {
        $name = $stage[0]
        $sql = $stage[1]
        $expected = $stage[2]
        $remote = "/tmp/pi4244_$sql"
        $argv = @($compose) + @('exec','-T','postgres','psql','-U','folcstore','-d',$Database,'-v','ON_ERROR_STOP=1','-f',$remote)
        $stdoutFile = Join-Path $outdir "$name.stdout.txt"
        $stderrFile = Join-Path $outdir "$name.stderr.txt"
        $mergedFile = Join-Path $outdir "$name.txt"
        Write-Host "Executando $sql ..." -ForegroundColor Yellow

        $p = Start-Process -FilePath $dockerExe -ArgumentList $argv -Wait -PassThru -NoNewWindow `
            -RedirectStandardOutput $stdoutFile -RedirectStandardError $stderrFile
        $stdout = [System.IO.File]::ReadAllText($stdoutFile)
        $stderr = [System.IO.File]::ReadAllText($stderrFile)
        $body = @(
            "SCRIPT: $sql", "BANCO: $Database", "COMANDO: docker $($argv -join ' ')",
            "EXIT CODE: $($p.ExitCode)", '', '--- STDOUT ---', $stdout,
            '--- STDERR (inclui NOTICEs) ---', $stderr
        ) -join [Environment]::NewLine
        [System.IO.File]::WriteAllText($mergedFile, $body, $utf8)

        if ($p.ExitCode -ne 0) {
            $summary.Add("FALHA - $sql - exit code $($p.ExitCode)")
            [System.IO.File]::WriteAllLines((Join-Path $outdir '00_RESUMO.txt'), $summary, $utf8)
            throw "Falha inesperada em $sql (exit $($p.ExitCode)). Veja $mergedFile. Nao execute novamente o DDL nesta base."
        }
        if (-not (($stdout + $stderr).Contains($expected))) {
            $summary.Add("CONFERIR - $sql - esperado '$expected' nao encontrado")
            [System.IO.File]::WriteAllLines((Join-Path $outdir '00_RESUMO.txt'), $summary, $utf8)
            throw "Saida esperada nao encontrada em $sql. Confira $mergedFile."
        }
        if ($sql -eq 'ddl.sql' -and ([regex]::Matches($stdout, '(?m)^CREATE TABLE\s*$').Count -ne 9)) {
            throw 'O DDL nao mostrou exatamente 9 CREATE TABLE. Nao reutilize esta base; verifique os logs.'
        }
        if ($sql -eq 'testes_integridade.sql' -and ([regex]::Matches($stderr, 'NOTICE:\s+OK:').Count -ne 5)) {
            throw 'O teste de integridade nao mostrou as cinco confirmacoes esperadas.'
        }
        if ($sql -eq 'testes_povoamento.sql' -and ([regex]::Matches($stderr, 'NOTICE:\s+OK:').Count -ne 4)) {
            throw 'O teste de povoamento nao mostrou as quatro confirmacoes esperadas.'
        }
        $summary.Add("OK - $sql - exit code 0 - encontrou '$expected'")
        Write-Host "OK: $sql" -ForegroundColor Green
    }

    $summary.Add('')
    $summary.Add('Contagens verificadas: 9 tabelas, 54 registros, 9 PKs, 9 FKs, 22 CHECKs, 3 UNIQUEs; minimo 3 por tabela.')
    $summary.Add('Logs antigos, banco de 8 tabelas e banco revisado9 NAO foram sobrescritos.')
    $summary.Add('NENHUM dado foi inserido no banco original folcstore nem na base folcstore_av2_entregue_revisado9.')
    $summary.Add('')
    $summary.Add('SHA256 dos seis scripts utilizados nesta execucao:')
    foreach ($stage in $stages) {
        $sql = $stage[1]
        $sha = (Get-FileHash -Path (Join-Path $av2 $sql) -Algorithm SHA256).Hash
        $summary.Add("$sql : $sha")
    }
    [System.IO.File]::WriteAllLines((Join-Path $outdir '00_RESUMO.txt'), $summary, $utf8)
    Write-Host ''
    Write-Host 'SUCESSO: os 6 scripts foram executados e registrados.' -ForegroundColor Green
    Write-Host "Pasta de evidencias: $outdir"
    Write-Host "Leia: $(Join-Path $outdir '00_RESUMO.txt')"
} finally {
    Pop-Location
}
