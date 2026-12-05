# Integrante 1 — Contexto do FolcStore com demonstração real do frontend

**Trecho do vídeo:** `00:00–02:00` · **Meta:** aproximadamente dois minutos · **Mínimo obrigatório:** 1min30s · **Dizer o nome completo** ao iniciar.

## Antes de gravar

1. Prepare o frontend conforme `roteiros/SETUP_FRONTEND_WINDOWS.md` (inclui Windows/PowerShell e teste do `json-server`).
2. Abra `http://localhost:3000`, confira o catálogo e deixe a busca limpa.
3. Ensaie a sequência **vitrine → busca `barro` → detalhe de peça → adicionar ao carrinho → abrir o carrinho**. Não entre no checkout; os outros integrantes precisam de tempo para demonstrar o banco.
4. Deixe o PDF `modelos_revisados/Modelo_Conceitual_Revisado_Grupo.pdf` à mão caso queira mostrar a transição para a modelagem.

## Cronograma de telas e ações

| Tempo | O que fazer na tela | O que destacar |
| --- | --- | --- |
| 00:00–00:20 | Página inicial do FolcStore | Nome completo e problema da visibilidade do artesanato |
| 00:20–00:45 | Rolagem curta da vitrine | Compradores encontram produtos; artesãos divulgam peças |
| 00:45–01:05 | Buscar por `barro` | Pesquisa do catálogo funcionando |
| 01:05–01:25 | Abrir um produto | Dados exibidos: título, preço, descrição e informações disponíveis |
| 01:25–01:40 | Adicionar ao carrinho e abrir o carrinho | Etapa do fluxo de compra do frontend |
| 01:40–02:00 | Voltar à vitrine ou mostrar o conceitual | Separação entre demo da interface e validação PostgreSQL; passagem para o integrante 2 |

## Fala completa sugerida (acompanhar os cliques)

Olá, meu nome é **[NOME COMPLETO]**, e vou apresentar o FolcStore, nosso marketplace voltado à divulgação e comercialização de produtos artesanais. O projeto procura aproximar artesãos e compradores, dando mais visibilidade a peças que muitas vezes dependem de canais dispersos de divulgação.

Aqui está a interface do nosso produto funcionando. Na página inicial, o comprador consegue visualizar uma vitrine de peças artesanais, com informações de produtos e suas categorias. Vou pesquisar por **barro** para mostrar como o catálogo permite localizar itens de interesse. Agora abro um produto para consultar seus detalhes, como descrição e preço.

Também podemos adicionar essa peça ao carrinho. Ao abrir o carrinho, vemos o item selecionado e uma etapa concreta da experiência de compra. Essas telas ajudam a visualizar o negócio que nosso projeto pretende atender: compradores pesquisam, artesãos oferecem produtos e o sistema precisa organizar pedidos e avaliações sem perder informações.

Mas nesta disciplina não basta apresentar a interface. O foco da nossa AV2 é a **estrutura física do banco de dados**. Por isso, revisamos os modelos após o feedback do professor e implementamos, separadamente, uma base acadêmica PostgreSQL com **nove tabelas** e dados fictícios consistentes.

É importante distinguir os ambientes: a interface desta demonstração usa uma API local de demonstração; não estamos dizendo que esse carrinho grava no PostgreSQL acadêmico. Nas próximas partes, o grupo mostrará os relacionamentos, os scripts e as validações reais do banco. Passo agora para o segundo integrante, que explicará as correções realizadas na modelagem.

## Avisos de gravação

- Leia o texto enquanto **executa os cliques**; a interface deve aparecer **em funcionamento**, não apenas em captura de tela.
- Ensaie com cronômetro; ajuste a velocidade para ficar aproximadamente entre 1min55s e 2min05s. Se estiver longo, encurte a rolagem da vitrine, não a explicação técnica.
- Não afirme integração da interface com o PostgreSQL acadêmico: o frontend desta demonstração utiliza `json-server`.
- Se uma página demorar, continue explicando o propósito da funcionalidade sem inventar resultados.

## Arquivos de apoio nesta pasta

- `roteiros/SETUP_FRONTEND_WINDOWS.md` e `.pdf`: instalação, inicialização e testes de conectividade.
- `roteiros/FRONTEND_ORIGEM_E_LIMITACOES.md`: cópia **anteriormente fornecida**, para ensaio local quando o frontend atual não estiver disponível.
- `modelos_revisados/Modelo_Conceitual_Revisado_Grupo.pdf`: passagem para a parte de modelagem.
- `diagrama_folcstore_dbeaver.png`: referência para os integrantes seguintes.
