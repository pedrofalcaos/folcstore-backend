# Frontend de referência — origem, limitações e arquivos

O arquivo `FRONTEND_SNAPSHOT_REFERENCIA.zip` é uma **cópia de frontend que o grupo havia compartilhado anteriormente**, não parte do `folcstore-backend-main (4).zip` atual.

**Fonte inspecionada:** `folcstore-frontend-main.zip`, diretório `folcstore-frontend-main/`.

Dados confirmados nessa cópia:

- Framework: Next.js 16 + React 19; `package.json` contém `npm run dev:full`.
- API fake: `json-server` sobre `running-db.json` / `base-db.json` pela porta `3001`.
- Web: `http://localhost:3000`.
- Configuração: `.env.example` contém `NEXT_PUBLIC_API_URL=http://localhost:3001`.
- A base `base-db.json` analisada continha 180 produtos sintéticos, além de perfis e pedidos.
- A página inicial mostra **Nossos Produtos**, busca e cartões; as páginas de produto permitem **Adicionar ao Carrinho**, e o cabeçalho possui **Carrinho**.

O repositório do backend atual **não** contém o código do frontend. Para a gravação final, idealmente use o código do frontend mais recente mantido pelo responsável; se ele tiver mudado, adapte os comandos antes de gravar. O `README.md` do snapshot aponta para `https://github.com/heitorjalfim/FolcStore.git`, mas essa URL não foi validada como versão atual neste trabalho.

**Atenção:** não inclua arquivos `.env.local` com informações sensíveis em commits ou capturas.
