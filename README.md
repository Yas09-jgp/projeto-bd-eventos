## projeto-bd-eventos


## Integrantes do grupo
    • Helena Biassi Rodrigues — RGM: 11261106110
    • Yasmin Gomes Silva — RGM: 11261103734
    • Fernando Ribeiro — RGM: 11261505663
    • Luã Higor Damásio — RGM: 11262502064

## O que usamos
- GitHub
- MySQL Workbench
- Banco de dados Eventos
  
## Como executar
No Workbench, abra os arquivos da pasta 02_scripts/ e rode um de cada vez, na ordem abaixo. Para a primeira execução, use o banco Eventos vazio e uma conta com permissão para criar as tabelas e os objetos do projeto.
1. 01_ddl_estrutura.sql — cria o banco, as nove tabelas, as restrições e os índices.
2. 02_dml_carga.sql — insere os dados de exemplo e ajusta o estoque inicial de acordo com os pedidos. No final, deixamos dois exemplos comentados de UPDATE e dois de DELETE.
3. 03_objetos_prog.sql — cria as views, funções, procedures e triggers. Rodamos esse arquivo depois da carga para evitar que o estoque inicial seja descontado duas vezes.
4. 04_dql_consultas.sql — roda as cinco consultas do trabalho e mostra os resultados das duas views.
5. 05_dtl_testes.sql — testa a venda, a baixa de estoque, o cancelamento, o histórico de preços e o ROLLBACK. Rode o arquivo inteiro na mesma sessão. No final, ele remove os registros criados para os testes.

## Por que escolhemos esses índices
- idx_evento_data_status — ajuda a encontrar eventos por período e filtrar pela situação do evento.
- idx_pedido_participante — ajuda a consultar o histórico de compras de um participante por data.
- idx_pedido_status_data — ajuda nos relatórios que filtram os pedidos por status e data.
- idx_eventos_local — facilita a busca dos eventos de um local e atende à chave estrangeira.
- idx_pagamento_pedido — deixamos o índice do nosso script original. A coluna id_pedido também tem a restrição UNIQUE, que já cria um índice para essa busca.

  
## Modelagem e vídeo
A pasta 01_modelagem/ é onde ficam a descrição do MER, o DER e os modelos lógico e físico. O modelo físico deve ser gerado por engenharia reversa no Workbench, usando o banco criado pelo primeiro script.

O link do vídeo de demonstração vai em 03_evidencias/link_video_demonstracao.txt. No vídeo, mostramos o DER e o modelo lógico, a execução dos três primeiros scripts, a baixa de estoque e o registro da alteração de preço.
