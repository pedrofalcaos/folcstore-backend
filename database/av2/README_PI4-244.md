# PI4-244 — Setup e vídeo do modelo entregue (8 entidades)

O vídeo de 10–15 minutos deverá mostrar o SQL **correspondente aos PDFs entregues** (não o SQL de 13 tabelas da versão anterior). Todos os 7 integrantes falam pelo menos 1min30s, com nome completo.

## 1. Pré-requisitos Windows

- Docker Desktop instalado e iniciado; `docker --version` e `docker compose version` devem funcionar.
- Repositório extraído e aberto no VS Code, na **raiz** onde está `compose.postgres.yaml`.
- PostgreSQL 17 via Docker Compose.
- DBeaver opcional para mostrar as tabelas e suas relações.

Se ainda não houver `.env.postgres` na raiz, copie `postgres.example.env` e substitua `SUBSTITUA_POR_SENHA_FORTE` por uma senha local. **Não inclua `.env.postgres` na entrega.**

```powershell
Copy-Item postgres.example.env .env.postgres
# Editar a senha no .env.postgres
# Rodar na raiz do backend:
docker compose --env-file .env.postgres -f compose.postgres.yaml up -d postgres
```

## 2. Preparar banco de DEMONSTRAÇÃO separado

```powershell
.\database\av2\preparar_demo.ps1
```

Essa rotina **não altera** o database `folcstore` já existente. Cria `folcstore_av2_entregue` vazio e copia os scripts para o contêiner. Se PowerShell bloquear o `.ps1`, após revisar o conteúdo, é possível usar somente na sessão atual `Set-ExecutionPolicy -Scope Process Bypass` ou executar o procedimento manual de cópia indicado abaixo.

O script, por segurança, **não recria nem destrói** um database que já exista. Para ensaio posterior, execute com `-Database folcstore_av2_entregue_demo_2`.

## 3. Execução para mostrar na gravação

Todos os comandos abaixo são executados no PowerShell **na raiz do backend**:

```powershell
docker compose --env-file .env.postgres -f compose.postgres.yaml exec -T postgres psql -U folcstore -d folcstore_av2_entregue -c "\dt"
docker compose --env-file .env.postgres -f compose.postgres.yaml exec -T postgres psql -U folcstore -d folcstore_av2_entregue -v ON_ERROR_STOP=1 -f /tmp/pi4244_ddl.sql
docker compose --env-file .env.postgres -f compose.postgres.yaml exec -T postgres psql -U folcstore -d folcstore_av2_entregue -v ON_ERROR_STOP=1 -f /tmp/pi4244_verificar_modelo.sql
docker compose --env-file .env.postgres -f compose.postgres.yaml exec -T postgres psql -U folcstore -d folcstore_av2_entregue -v ON_ERROR_STOP=1 -f /tmp/pi4244_seed_dml.sql
docker compose --env-file .env.postgres -f compose.postgres.yaml exec -T postgres psql -U folcstore -d folcstore_av2_entregue -v ON_ERROR_STOP=1 -f /tmp/pi4244_verificar_povoamento.sql
```

Para rodar os testes com mensagens `NOTICE: OK`:

```powershell
docker compose --env-file .env.postgres -f compose.postgres.yaml exec -T postgres psql -U folcstore -d folcstore_av2_entregue -v ON_ERROR_STOP=1 -f /tmp/pi4244_testes_integridade.sql
docker compose --env-file .env.postgres -f compose.postgres.yaml exec -T postgres psql -U folcstore -d folcstore_av2_entregue -v ON_ERROR_STOP=1 -f /tmp/pi4244_testes_povoamento.sql
```

Dois testes obrigatórios de falha **nativa** (é correto que cada comando termine com `ERROR:`):

```powershell
docker compose --env-file .env.postgres -f compose.postgres.yaml exec -T postgres psql -U folcstore -d folcstore_av2_entregue -v ON_ERROR_STOP=1 -f /tmp/pi4244_erro_check_visivel.sql
docker compose --env-file .env.postgres -f compose.postgres.yaml exec -T postgres psql -U folcstore -d folcstore_av2_entregue -v ON_ERROR_STOP=1 -f /tmp/pi4244_erro_fk_visivel.sql
```

**Se não for usar o `.ps1`:** após criar o novo database vazio com `psql -d postgres -c "CREATE DATABASE folcstore_av2_entregue;"`, copie cada arquivo com `docker compose --env-file .env.postgres -f compose.postgres.yaml cp database/av2/ddl.sql postgres:/tmp/pi4244_ddl.sql` (repita para seed e verificadores). Depois rode os comandos acima.

## 4. DBeaver

1. Em **Nova conexão > PostgreSQL**, preencher Host: `127.0.0.1`, Porta: `5433`, Banco: `folcstore_av2_entregue`, Usuário: `folcstore` e senha de `.env.postgres`.
2. Clicar **Testar conexão**, **Concluir**.
3. Expandir `Schemas > public > Tables`. Depois do DDL deverão aparecer **8 tabelas**.
4. Abrir `enderecos` para ver a chave composta, `itens_vendidos` para ver a N:M e `avaliacoes` para ver `id_pedido` como PK/FK.
5. Para diagrama, selecionar as tabelas e utilizar a opção **ER Diagram** do DBeaver.

## 5. Divisão de 7 integrantes (14 minutos)

- **Integrante 1, 0–2 min:** contextualização + demonstração breve da aplicação. **Avisar que a aplicação e o SQL acadêmico são ambientes diferentes**, se necessário.
- **Integrante 2, 2–4 min:** exibir os dois PDFs realmente entregues e contar as 8 entidades.
- **Integrante 3, 4–6 min:** mostrar no DBeaver as chaves compostas (`enderecos`, `itens_vendidos`) e avaliação 1:0..1.
- **Integrante 4, 6–8 min:** mostrar DDL no VS Code e explicar `NUMERIC(12,2)`, `VARCHAR(8)`, `CHECK`, `UNIQUE`, `ON DELETE`.
- **Integrante 5, 8–10 min:** mostrar seed DML e consultas com comprador, artesão, pedido, produto e total.
- **Integrante 6, 10–12 min:** execução de DDL, validação de 8 tabelas, seed e verificação de povoamento.
- **Integrante 7, 12–14 min:** dois erros esperados (`CHECK` e `FK`), explicar integridade e concluir.

Os dados originais de 13 tabelas e seus logs não representam esta nova versão e **não devem ser mostrados como prova dos oito modelos**. Gere novas evidências.
