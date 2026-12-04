USE Eventos;


-- Objetivo: listar ingressos vendidos com participante, evento e organizador.

SELECT
    p.id_pedido,
    pa.nome_participante AS participante,
    e.titulo_evento AS evento,
    o.nome_organizador AS organizador,
    l.tipo_lote AS lote,
    i.quantidade,
    i.quantidade * i.preco_unitario AS subtotal

FROM Pedidos p
INNER JOIN Participantes pa ON pa.id_participante = p.id_participante
INNER JOIN Item_pedido i ON i.id_pedido = p.id_pedido
INNER JOIN Lotes l ON l.id_lote = i.id_lote
INNER JOIN Eventos e ON e.id_evento = l.id_evento
INNER JOIN Organizadores o ON o.id_organizador = e.id_organizador

WHERE p.status_pedido = 'PAGO'

ORDER BY p.id_pedido;


-- Objetivo: identificar eventos sem ingressos vendidos.

SELECT
    e.id_evento,
    e.titulo_evento,
    e.status_evento,
    e.data_inicio

FROM Eventos e
LEFT JOIN Lotes l ON l.id_evento = e.id_evento
LEFT JOIN Item_pedido i ON i.id_lote = l.id_lote
LEFT JOIN Pedidos p
    ON p.id_pedido = i.id_pedido
    AND p.status_pedido = 'PAGO'

GROUP BY e.id_evento, e.titulo_evento,
         e.status_evento, e.data_inicio

HAVING COUNT(p.id_pedido) = 0;


-- Objetivo: identificar participantes que nunca fizeram pedidos.

SELECT
    pa.id_participante,
    pa.nome_participante,
    pa.email

FROM Participantes pa
LEFT JOIN Pedidos p ON p.id_participante = pa.id_participante

WHERE p.id_pedido IS NULL;


-- Objetivo: analisar os ingressos vendidos e a receita por categoria.

SELECT
    e.categoria,
    COUNT(DISTINCT p.id_pedido) AS pedidos_pagos,
    SUM(i.quantidade) AS ingressos_vendidos,
    SUM(i.quantidade * i.preco_unitario) AS receita_bruta,
    ROUND(AVG(i.preco_unitario), 2) AS preco_medio

FROM Eventos e
INNER JOIN Lotes l ON l.id_evento = e.id_evento
INNER JOIN Item_pedido i ON i.id_lote = l.id_lote
INNER JOIN Pedidos p ON p.id_pedido = i.id_pedido

WHERE p.status_pedido = 'PAGO'

GROUP BY e.categoria

ORDER BY receita_bruta DESC;



-- Objetivo: consultar eventos agendados com percentual de lotação
-- e taxa de serviço do ingresso mais caro.

SELECT
    e.id_evento,
    e.titulo_evento,
    e.data_inicio,
    fn_lotacao_percentual_evento(e.id_evento) AS lotacao_pct,
    fn_calcular_taxa_servico(MAX(l.preco_unitario)) AS taxa_ingresso

FROM Eventos e
INNER JOIN Lotes l ON l.id_evento = e.id_evento

WHERE e.status_evento = 'Agendado'
AND e.data_inicio >= CURRENT_DATE()
AND e.data_inicio < DATE_ADD(
    MAKEDATE(YEAR(CURRENT_DATE()), 1),
    INTERVAL 1 YEAR
)

GROUP BY e.id_evento, e.titulo_evento, e.data_inicio

ORDER BY lotacao_pct DESC;


-- CONSULTAS DAS VIEWS

SELECT * FROM vw_resumo_financeiro_eventos;

SELECT * FROM vw_detalhe_ingressos_participante;

