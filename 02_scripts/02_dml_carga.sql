USE Eventos;



INSERT INTO Organizadores
(id_organizador, nome_organizador, tipo_pessoa, documento, email, telefone)
VALUES
(1, 'Tech Eventos Ltda', 'pj', '12345678000190', 'contato@techeventos.com.br', '(11) 4799-1001'),
(2, 'Maria Souza', 'pf', '11122233344', 'maria.souza@email.com', '(11) 98888-2002'),
(3, 'Instituto Cultural Mogi', 'pj', '98765432000110', 'cultura@icmogi.org.br', '(11) 4799-3003'),
(4, 'Atletica UMC', 'pj', '45678912000155', 'atletica@umc.br', '(11) 4798-4004');



INSERT INTO Local_evento
(id_local_evento, nome_local, logradouro, numero, bairro, cidade, uf, cep, capacidade_maxima)
VALUES
(1, 'Arena Mogi', 'Av. Cívica', 1000, 'Centro', 'Mogi das Cruzes', 'SP', '08710000', 500),
(2, 'Teatro Municipal', 'Rua Dr. Deodato Wertheimer', 200, 'Centro', 'Mogi das Cruzes', 'SP', '08710001', 300),
(3, 'Auditório UMC', 'Av. Dr. Cândido X. de Almeida e Souza', 200, 'Centro Cívico', 'Mogi das Cruzes', 'SP', '08780911', 200),
(4, 'Ginásio Municipal', 'Rua Gen. Francisco Glicério', 350, 'Centro', 'Mogi das Cruzes', 'SP', '08710002', 400);




INSERT INTO Eventos
(id_evento, id_local_evento, id_organizador, titulo_evento, descricao, categoria, data_inicio, data_fim, status_evento)
VALUES
(1, 1, 1, 'Festival Rock Mogi', 'Festival com bandas locais e nacionais', 'Show', '2026-12-12 20:00:00', '2026-12-13 01:00:00', 'Agendado'),
(2, 3, 1, 'Workshop SQL Prático', 'Oficina de SQL com MySQL', 'Workshop', '2026-12-05 09:00:00', '2026-12-05 17:00:00', 'Agendado'),
(3, 3, 3, 'Palestra IA na Educação', 'Impactos da IA no ensino', 'Palestra', '2026-12-10 19:00:00', '2026-12-10 21:00:00', 'Agendado'),
(4, 2, 3, 'Noite de Jazz', 'Quarteto de jazz ao vivo', 'Show', '2026-11-28 20:00:00', '2026-11-28 23:00:00', 'Agendado'),
(5, 4, 4, 'Campeonato Futsal Universitário', 'Final do campeonato interfaculdades', 'Esporte', '2026-12-19 14:00:00', '2026-12-19 20:00:00', 'Agendado'),
(6, 3, 2, 'Oficina de Fotografia', 'Fotografia de rua para iniciantes', 'Workshop', '2026-11-14 14:00:00', '2026-11-14 18:00:00', 'Encerrado'),
(7, 2, 2, 'Stand-up Comedy', 'Noite de stand-up com 3 comediantes', 'Show', '2026-12-20 20:00:00', '2026-12-20 22:30:00', 'Agendado'),
(8, 3, 4, 'Hackathon UMC', 'Maratona de programação de 8 horas', 'Workshop', '2026-10-10 08:00:00', '2026-10-10 18:00:00', 'Encerrado'),
(9, 1, 1, 'Show Sertanejo', 'Show cancelado por indisponibilidade do artista', 'Show', '2026-11-07 21:00:00', '2026-11-08 01:00:00', 'Cancelado'),
(10, 2, 3, 'Peça Teatral: O Auto da Compadecida', 'Montagem teatral clássica', 'Show', '2026-12-15 19:30:00', '2026-12-15 21:30:00', 'Agendado');




INSERT INTO Lotes
(id_lote, id_evento, tipo_lote, preco_unitario, quantidade_total, quantidade_disponivel, data_inicio_venda, data_fim_venda)
VALUES
(1, 1, '1º Lote Pista', 80.00, 200, 198, '2026-10-01 00:00:00', '2026-12-12 18:00:00'),
(2, 1, 'Lote VIP', 250.00, 100, 99, '2026-10-01 00:00:00', '2026-12-12 18:00:00'),
(3, 1, 'Meia-Entrada', 40.00, 100, 97, '2026-10-01 00:00:00', '2026-12-12 18:00:00'),
(4, 2, 'Lote Estudante', 50.00, 60, 58, '2026-10-01 00:00:00', '2026-12-04 23:59:59'),
(5, 2, 'Lote Geral', 100.00, 60, 59, '2026-10-01 00:00:00', '2026-12-04 23:59:59'),
(6, 3, 'Inscrição Solidária', 20.00, 100, 97, '2026-10-01 00:00:00', '2026-12-10 18:00:00'),
(7, 3, 'Lote Geral', 40.00, 80, 80, '2026-10-01 00:00:00', '2026-12-10 18:00:00'),
(8, 4, 'Plateia', 120.00, 150, 148, '2026-10-01 00:00:00', '2026-11-28 18:00:00'),
(9, 4, 'Camarote', 220.00, 50, 50, '2026-10-01 00:00:00', '2026-11-28 18:00:00'),
(10, 4, 'Meia-Entrada', 60.00, 80, 78, '2026-10-01 00:00:00', '2026-11-28 18:00:00'),
(11, 5, 'Arquibancada', 30.00, 200, 196, '2026-10-15 00:00:00', '2026-12-19 12:00:00'),
(12, 5, 'Meia-Entrada', 15.00, 100, 98, '2026-10-15 00:00:00', '2026-12-19 12:00:00'),
(13, 6, 'Lote Único', 90.00, 40, 38, '2026-09-01 00:00:00', '2026-11-13 23:59:59'),
(14, 7, 'Plateia', 100.00, 200, 198, '2026-10-01 00:00:00', '2026-12-20 18:00:00'),
(15, 7, 'Meia-Entrada', 50.00, 60, 59, '2026-10-01 00:00:00', '2026-12-20 18:00:00'),
(16, 8, 'Inscrição', 25.00, 100, 96, '2026-09-01 00:00:00', '2026-10-09 18:00:00'),
(17, 9, 'Pista', 90.00, 300, 300, '2026-09-15 00:00:00', '2026-11-06 18:00:00'),
(18, 10, 'Plateia', 70.00, 150, 150, '2026-11-01 00:00:00', '2026-12-14 18:00:00');



INSERT INTO Participantes
(id_participante, nome_participante, cpf, email, telefone, data_cadastro)
VALUES
(1, 'Ana Beatriz Lima', '10000000001', 'ana.lima@email.com', '(11) 97001-0001', '2026-09-10'),
(2, 'Bruno Carvalho', '10000000002', 'bruno.carvalho@email.com', '(11) 97001-0002', '2026-09-11'),
(3, 'Carla Mendes', '10000000003', 'carla.mendes@email.com', '(11) 97001-0003', '2026-09-12'),
(4, 'Diego Ferreira', '10000000004', 'diego.ferreira@email.com', '(11) 97001-0004', '2026-09-13'),
(5, 'Elisa Rocha', '10000000005', 'elisa.rocha@email.com', '(11) 97001-0005', '2026-09-14'),
(6, 'Felipe Andrade', '10000000006', 'felipe.andrade@email.com', '(11) 97001-0006', '2026-09-15'),
(7, 'Gabriela Torres', '10000000007', 'gabriela.torres@email.com', '(11) 97001-0007', '2026-09-16'),
(8, 'Henrique Duarte', '10000000008', 'henrique.duarte@email.com', '(11) 97001-0008', '2026-09-17'),
(9, 'Isabela Nunes', '10000000009', 'isabela.nunes@email.com', '(11) 97001-0009', '2026-09-18'),
(10, 'João Pedro Alves', '10000000010', 'joao.alves@email.com', '(11) 97001-0010', '2026-09-19'),
(11, 'Karina Souza', '10000000011', 'karina.souza@email.com', '(11) 97001-0011', '2026-11-01'),
(12, 'Lucas Martins', '10000000012', 'lucas.martins@email.com', '(11) 97001-0012', '2026-11-02');




INSERT INTO Pedidos
(id_pedido, id_participante, data_pedido, status_pedido, valor_total, taxa_servico)
VALUES
(1, 1, '2026-10-05', 'PAGO', 160.00, 16.00),
(2, 2, '2026-10-06', 'PAGO', 290.00, 23.20),
(3, 3, '2026-10-10', 'PAGO', 200.00, 20.00),
(4, 4, '2026-10-15', 'PAGO', 300.00, 24.00),
(5, 5, '2026-10-20', 'PENDENTE', 120.00, 12.00),
(6, 6, '2026-10-22', 'CANCELADO', 80.00, 8.00),
(7, 7, '2026-09-20', 'PAGO', 180.00, 18.00),
(8, 8, '2026-11-01', 'PAGO', 250.00, 20.00),
(9, 9, '2026-09-25', 'PAGO', 100.00, 10.00),
(10, 10, '2026-10-01', 'ESTORNADO', 180.00, 18.00),
(11, 1, '2026-11-05', 'PAGO', 110.00, 11.00),
(12, 3, '2026-11-10', 'PAGO', 120.00, 12.00);



INSERT INTO Item_pedido
(id_item_pedido, id_pedido, id_lote, quantidade, preco_unitario)
VALUES
(1, 1, 1, 2, 80.00),
(2, 2, 2, 1, 250.00),
(3, 2, 3, 1, 40.00),
(4, 3, 4, 2, 50.00),
(5, 3, 5, 1, 100.00),
(6, 4, 6, 3, 20.00),
(7, 4, 8, 2, 120.00),
(8, 5, 11, 4, 30.00),
(9, 6, 1, 1, 80.00),
(10, 7, 13, 2, 90.00),
(11, 8, 14, 2, 100.00),
(12, 8, 15, 1, 50.00),
(13, 9, 16, 4, 25.00),
(14, 10, 17, 2, 90.00),
(15, 11, 3, 2, 40.00),
(16, 11, 12, 2, 15.00),
(17, 12, 10, 2, 60.00);




INSERT INTO Pagamento
(id_pagamento, id_pedido, metodo, data_confirmacao, valor_liquidado)
VALUES
(1, 1, 'PIX', '2026-10-05 10:02:00', 176.00),
(2, 2, 'Cartão de Crédito', '2026-10-06 14:33:00', 313.20),
(3, 3, 'Boleto', '2026-10-11 10:00:00', 220.00),
(4, 4, 'PIX', '2026-10-15 16:47:00', 324.00),
(5, 7, 'Cartão de Crédito', '2026-09-20 13:12:00', 198.00),
(6, 8, 'PIX', '2026-11-01 20:06:00', 270.00),
(7, 9, 'PIX', '2026-09-25 08:41:00', 110.00),
(8, 10, 'Cartão de Crédito', '2026-10-01 12:03:00', 198.00),
(9, 11, 'PIX', '2026-11-05 19:31:00', 121.00),
(10, 12, 'Boleto', '2026-11-11 09:00:00', 132.00);
