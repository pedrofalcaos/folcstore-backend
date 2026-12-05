# PI4-244 — Roteiro geral dos sete integrantes — 9 tabelas

**Duração-alvo:** 14 minutos. **Cada integrante:** cerca de 2 minutos, no mínimo 1min30s. Dizer nome completo ao começar. Não ultrapassar 15 minutos no vídeo inteiro.

| Tempo | Pessoa | Tela mostrada | Conteúdo-chave |
|---|---|---|---|
| 00:00–02:00 | 1 | Visão geral FolcStore e, se operacional, interface da aplicação | O marketplace e a necessidade de persistência consistente; separação da demonstração acadêmica |
| 02:00–04:00 | 2 | PDFs em `modelos_revisados/` | Feedback docente, `Usuario` como superclasse, três especializações e sobreposição |
| 04:00–06:00 | 3 | DBeaver: diagrama com 9 tabelas | 9 FKs, chaves próprias de Avaliação/Itens Vendidos, FK de Produto–Artesão |
| 06:00–08:00 | 4 | `ddl.sql`, seleções no VS Code | `NUMERIC(12,2)`, `VARCHAR(30)` status, PK/FK, CHECK/UNIQUE |
| 08:00–10:00 | 5 | `seed_dml.sql` e consulta `verificar_povoamento.sql` | 54 registros, usuário 201 sobreposto e consulta até o artesão por produto |
| 10:00–12:00 | 6 | PowerShell em banco novo (ex.: `folcstore_av2_entregue_demo9`) | `CREATE TABLE` ×9, `COMMIT`, testes `NOTICE: OK`, seed 54 |
| 12:00–14:00 | 7 | PowerShell; erros reais de `CHECK` e `FK` | Erros esperados, restrições e conclusão |

Os dois diagramas atuais estão em `modelos_revisados/`; os antigos constam em `modelos_historicos/` apenas para histórico. As falas completas estão em `roteiros/Integrante_01.md` a `roteiros/Integrante_07.md` e também disponíveis em Word. A fala do apresentador 6 usa um banco **novo** separado daquele que já foi povoado. O apresentador 7 mostra dois `ERROR:` intencionais; eles não significam falha do trabalho.

**Nota de transparência:** não afirmar integração do frontend ao PostgreSQL acadêmico: o Prisma/Express da aplicação segue separado. Não alegar que triggers validam totais ou um papel obrigatório para todo usuário; o conjunto de testes apenas verifica os dados carregados.

## Demonstração da interface pelo Integrante 1

O Integrante 1 fará em ~2 minutos uma demonstração **ao vivo no navegador** do frontend FolcStore: abrir catálogo, buscar `barro`, consultar detalhes e adicionar um item ao carrinho. Preparar o frontend local antes da gravação (`npm ci`, `.env.local`, `running-db.json`, `npm run dev:full`). Consultar `roteiros/SETUP_FRONTEND_WINDOWS.md`. **A UI utiliza uma API fake `json-server`; ela não está comprovadamente integrada ao PostgreSQL acadêmico da AV2**.
