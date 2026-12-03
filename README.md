# projeto-bd-eventos
Neste trabalho, montamos um banco de dados para organizar eventos e controlar a venda de ingressos. O banco guarda os dados dos locais, organizadores, lotes, participantes, pedidos e pagamentos. Também fizemos consultas para acompanhar as vendas e testes para conferir se o estoque e o histórico de preços são atualizados corretamente.

Integrantes do grupo
- Helena Biassi Rodrigues — RGM 11261106110
- Yasmin Gomes Silva — RGM 11261103734
- Fernando Ribeiro — RGM 11261505663
- Luã Higor Damásio — RGM 11262502064

O que usamos
- GitHub para organizar e compartilhar os arquivos do projeto
- MySQL Workbench para executar os scripts
- MySQL como sistema de banco de dados, com o banco Eventos

Como executamos
No MySQL Workbench, abrimos os arquivos da pasta 02_scripts/ e executamos um de cada vez, na ordem abaixo. Na primeira execução, usamos uma conta com permissão para criar o banco e seus objetos. Se o banco Eventos já existir, ele deve estar vazio antes de rodar os scripts.
1. 01_ddl_estrutura.sql — Criamos o banco, as nove tabelas, as restrições e os índices.
2. 02_dml_carga.sql — Inserimos os dados de exemplo e ajustamos o estoque inicial de acordo com os pedidos. No final do arquivo, deixamos dois exemplos comentados de UPDATE e dois de DELETE.
3. 03_objetos_prog.sql — Criamos as views, funções, procedures e triggers. Executamos esse arquivo depois da carga para evitar que o estoque inicial seja descontado duas vezes.
4. 04_dql_consultas.sql — Executamos as cinco consultas do trabalho e conferimos os resultados das duas views.
5. 05_dtl_testes.sql — Testamos a venda, a baixa de estoque, o cancelamento, o histórico de preços e o ROLLBACK. Executamos o arquivo inteiro na mesma sessão. Ao final, o script remove os registros criados para os testes.

Por que escolhemos esses índices
- idx_evento_data_status — Ajuda a buscar eventos por período e a filtrar os resultados pela situação do evento.
- idx_pedido_participante — Facilita a consulta do histórico de compras de um participante por período.
- idx_pedido_status_data — Ajuda nas consultas que filtram os pedidos por status e data.
- idx_eventos_local — Facilita a busca de eventos por local e atende à chave estrangeira.
- idx_pagamento_pedido — Mantivemos esse índice do script original. A restrição UNIQUE em id_pedido também fornece um índice para essa busca.
  
Modelagem e vídeo

Na pasta 01_modelagem/, reunimos a descrição do MER, o DER e os modelos lógico e físico. O modelo físico deve ser gerado por engenharia reversa no MySQL Workbench, a partir do banco criado pelo primeiro script.

O link do vídeo de demonstração fica em 03_evidencias/link_video_demonstracao.txt. No vídeo, apresentamos o DER e o modelo lógico juntos em uma única interface. Também mostramos a execução dos três primeiros scripts, a baixa de estoque após uma venda e o registro da alteração de preço no histórico.
