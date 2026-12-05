# Integrante 1 — Setup completo do frontend FolcStore (Windows / PowerShell)

**Objetivo:** apresentar o **produto funcionando** em aproximadamente **50 a 75 segundos** da fala do integrante 1, dentro de uma intervenção total de cerca de **2 minutos**. O frontend é uma aplicação **Next.js**, com API local **json-server**, conforme a cópia do frontend anteriormente enviada pelo grupo. **O ZIP mais recente do backend não contém a pasta do frontend**. Esta preparação não instala nem conecta o frontend ao PostgreSQL acadêmico da AV2.

## 1. Antes de gravar

- Tenha **Node.js 20 ou superior** e `npm` disponíveis. Verifique com `node --version` e `npm --version`.
- Separe dois projetos distintos: `folcstore-backend` (banco acadêmico em `database/av2`) e **frontend FolcStore**. Não execute `npm run dev` na pasta do backend esperando que a vitrine abra.
- Use a cópia do projeto frontend do grupo. Como alternativa para ensaio, este kit inclui `FRONTEND_SNAPSHOT_REFERENCIA.zip`, referente a um ZIP compartilhado anteriormente; ele **não é uma captura da versão mais recente do repositório frontend**.
- Se preferir baixar o frontend de seu GitHub, o `README.md` da cópia anterior indicava `https://github.com/heitorjalfim/FolcStore.git`. Confira o endereço e a versão com o responsável pelo frontend antes de gravar.

## 2. Iniciar a versão local com dados de demonstração

Abra **um terminal PowerShell na raiz do frontend**, onde estão `package.json` e `base-db.json`. Execute:

```powershell
node --version
npm --version
npm ci

# Se o frontend ainda não tiver configuração local:
if (-not (Test-Path .env.local)) { Copy-Item .env.example .env.local }

# Inicializa os dados JSON somente se ainda não houver uma base local:
if (-not (Test-Path running-db.json)) { Copy-Item base-db.json running-db.json }

npm run dev:full
```

**Por que não usamos `npm run produzirDB` no PowerShell?** Na cópia do frontend, esse script contém `cp base-db.json running-db.json`, comando típico de Linux/macOS, que pode falhar no terminal Windows. `Copy-Item` é a alternativa apropriada. **Não use `-Force`**, para evitar sobrescrever uma base de demonstração já modificada.

Na cópia analisada, `npm run dev:full` inicia dois serviços locais:

| Serviço | URL | O que fornece |
| --- | --- | --- |
| Frontend Next.js | `http://localhost:3000` | Vitrine e páginas do produto |
| API de demonstração json-server | `http://localhost:3001/products` | Catálogo de dados simulados |

A variável `.env.local` deve conter `NEXT_PUBLIC_API_URL=http://localhost:3001`, como no `.env.example` do frontend. Se uma das portas já estiver ocupada, pare o processo concorrente ou adapte os endereços de forma consistente. **A API fake local não é o banco PostgreSQL acadêmico da AV2.**

## 3. Teste técnico rápido (antes de iniciar a gravação)

Em **outro terminal** PowerShell, na máquina que está executando a interface:

```powershell
(Invoke-RestMethod 'http://localhost:3001/products' | Measure-Object).Count
```

A cópia `base-db.json` inspecionada continha **180 produtos de demonstração**. O número poderá mudar na versão atual do grupo; a checagem serve para assegurar que a API está respondendo, não para estabelecer a contagem oficial da AV2.

Abra `http://localhost:3000` no navegador e teste: a página **Nossos Produtos** carrega; digite `barro` na busca; abra um cartão de produto; clique em **Adicionar ao Carrinho**; abra **Carrinho** no cabeçalho para visualizar o item. **Não precisa fazer checkout nem login** nesta parte; mantenha a demonstração curta e confiável.

## 4. Cronograma visual de aproximadamente 2 minutos

| Momento | Tela/ação | Objetivo |
| --- | --- | --- |
| `00:00–00:20` | Navegador em `http://localhost:3000` | Nome completo + problema resolvido pelo marketplace |
| `00:20–00:45` | Vitrine com produtos | Mostrar produtores, peças artesanais e catálogo |
| `00:45–01:05` | Busca por `barro` | Mostrar a descoberta de itens em funcionamento |
| `01:05–01:25` | Abrir detalhe de produto | Mostrar título, preço e estoque/informações conforme a tela |
| `01:25–01:40` | **Adicionar ao Carrinho**, abrir carrinho | Mostrar um fluxo real da interface |
| `01:40–01:55` | Retornar à vitrine ou exibir o diagrama conceitual | Explicar que o banco da AV2 será demonstrado separadamente |
| `01:55–02:00` | Pausa e transição | Passar para o integrante 2 |

**Dica:** abra antes um produto em outra aba, mantenha zoom do navegador em ~100–110% e feche notificações. Não fique mais de 5–10 segundos sem narrar enquanto carrega uma página.

## 5. Se o frontend não iniciar ou estiver sem dados

- `npm` não reconhecido: confirme a instalação do Node.js e abra um novo terminal.
- Erro `cp` ao rodar `produzirDB`: use `Copy-Item base-db.json running-db.json`.
- Mensagem **Não foi possível carregar os produtos**: verifique `http://localhost:3001/products`, `.env.local` e `npm run dev:full`.
- Porta `3000` ou `3001` ocupada: encerre o processo que está usando a porta, sem mexer no banco PostgreSQL.
- Sem tempo para resolver durante a gravação: use o **diagrama conceitual** do kit para contextualizar o produto e explique que a execução PostgreSQL aparece nas próximas partes. Não mostre capturas como se fossem uma execução ao vivo.

## 6. O que NÃO afirmar na apresentação

O frontend examinado utiliza **json-server com `running-db.json`**. O PostgreSQL 17 da AV2 foi demonstrado separadamente com **9 tabelas, 54 registros sintéticos e testes de integridade**. Portanto, **não diga que adicionar ao carrinho grava no banco acadêmico**; a demonstração inicial comprova a experiência da aplicação, enquanto os integrantes seguintes comprovam o modelo físico em PostgreSQL.

> Observação de versão: as configurações descritas foram verificadas na cópia `folcstore-frontend-main.zip` anteriormente compartilhada, com Next.js 16 e `dev:full`. Não foi possível confirmar a configuração do frontend mais recente a partir do ZIP atual, que contém apenas o backend.
