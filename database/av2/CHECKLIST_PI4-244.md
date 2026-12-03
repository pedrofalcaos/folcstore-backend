# Checklist — AV2 do modelo efetivamente entregue

- [ ] Confirmar que `Conceptual model - BRMW.pdf` e `Logic model - BRMW.pdf` são os modelos do Módulo 1 a usar.
- [ ] Revisar a única decisão complementar: `avaliacoes.id_pedido` é PK/FK, pois o lógico omitiu indicação de PK.
- [ ] Abrir `database/av2/ddl.sql` e confirmar as 8 tabelas (sem `usuarios`, `carrinhos`, `imagens_produto` ou `postagens`).
- [ ] Confirmar `enderecos` e `itens_vendidos` com chaves primárias compostas.
- [ ] Manter `pedidos.id_artesao` e atributos de endereço dentro de `pedidos`.
- [ ] Preparar um **novo** PostgreSQL database para não misturar com o esquema anterior.
- [ ] Executar `ddl.sql` e `verificar_modelo.sql` sem erros.
- [ ] Executar `seed_dml.sql` e `verificar_povoamento.sql` sem erros.
- [ ] Confirmar 8 tabelas, 53 registros e ao menos 3 linhas em cada.
- [ ] Executar `testes_integridade.sql` e `testes_povoamento.sql`.
- [ ] Registrar no vídeo dois `ERROR:` *esperados* (`erro_check_visivel.sql` e `erro_fk_visivel.sql`).
- [ ] Mostrar a aplicação apenas como contexto; não alegar integração ao PostgreSQL acadêmico sem demonstração real.
- [ ] Distribuir ~14 minutos entre os 7, cada um falando ≥1m30s e identificando-se.
- [ ] Enviar `ddl.sql` e `seed_dml.sql` e link do vídeo até 07/12/2026.
- [ ] Não incluir `.env`, credenciais, nem logs do modelo anterior como se fossem atuais.
