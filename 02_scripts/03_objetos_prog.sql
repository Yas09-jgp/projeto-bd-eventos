USE Eventos;

-- FUNCTIONS

DELIMITER $$

DROP FUNCTION IF EXISTS fn_calcular_taxa_servico$$

create function fn_calcular_taxa_servico(preco_unitario decimal(10,2))
returns decimal(10,2)
deterministic no sql
begin
    if preco_unitario is null or preco_unitario <= 0 then
        return 0.00;
    elseif preco_unitario <= 200.00 then
        return round(preco_unitario * 0.10, 2);
    end if;

    return round(preco_unitario * 0.08, 2);
end$$


DROP FUNCTION IF EXISTS fn_lotacao_percentual_evento$$

create function fn_lotacao_percentual_evento(p_id_evento int)
returns decimal(10,2)
not deterministic
reads sql data
begin

    declare v_capacidade int;
    declare v_vendidos int;

    select capacidade_maxima
    into v_capacidade
    from Eventos e
    inner join Local_evento lc
        on lc.id_local_evento = e.id_local_evento
    where e.id_evento = p_id_evento;

    if v_capacidade is null or v_capacidade = 0 then
        return null;
    end if;

    select coalesce(sum(i.quantidade), 0)
    into v_vendidos
    from Lotes l
    inner join Item_pedido i
        on i.id_lote = l.id_lote
    inner join Pedidos p
        on p.id_pedido = i.id_pedido
    where l.id_evento = p_id_evento
    and p.status_pedido = 'PAGO';

    return round(v_vendidos * 100.00 / v_capacidade, 2);

end$$

DELIMITER ;


-- TRIGGERS

DELIMITER $$

DROP TRIGGER IF EXISTS trg_atualizar_estoque_apos_venda$$

create trigger trg_atualizar_estoque_apos_venda
after insert on item_pedido
for each row
begin
    update lotes
    set quantidade_disponivel = quantidade_disponivel - new.quantidade
    where id_lote = new.id_lote;
end$$


DROP TRIGGER IF EXISTS trg_auditoria_preco_lote$$

create trigger trg_auditoria_preco_lote
after update on lotes
for each row
begin

    if old.preco_unitario <> new.preco_unitario then

        insert into log_alteracao_preco(id_lote, usuario, valor_antigo, valor_novo)
        values (new.id_lote, current_user(), old.preco_unitario, new.preco_unitario);

    end if;

end$$


DROP TRIGGER IF EXISTS trg_capacidade_lote$$

create trigger trg_capacidade_lote
before insert on lotes
for each row
begin

    declare v_cap int;
    declare v_soma int;

    select max(lc.capacidade_maxima)
    into v_cap
    from eventos e
    join local_evento lc on lc.id_local_evento = e.id_local_evento
    where e.id_evento = new.id_evento;

    select coalesce(sum(quantidade_total), 0)
    into v_soma
    from lotes
    where id_evento = new.id_evento;

    if v_cap is null or v_soma + new.quantidade_total > v_cap then
        signal sqlstate '45000'
        set message_text = 'Capacidade do local excedida!';
    end if;

end$$


DROP TRIGGER IF EXISTS trg_capacidade_lote_update$$

create trigger trg_capacidade_lote_update
before update on lotes
for each row
begin

    declare v_cap int;
    declare v_soma int;

    select max(lc.capacidade_maxima)
    into v_cap
    from eventos e
    join local_evento lc on lc.id_local_evento = e.id_local_evento
    where e.id_evento = new.id_evento;

    select coalesce(sum(quantidade_total), 0)
    into v_soma
    from lotes
    where id_evento = new.id_evento
    and id_lote <> old.id_lote;

    if v_cap is null or v_soma + new.quantidade_total > v_cap then
        signal sqlstate '45000'
        set message_text = 'Capacidade do local excedida!';
    end if;

end$$


DROP TRIGGER IF EXISTS trg_validar_preco_lote$$

create trigger trg_validar_preco_lote
before insert on lotes
for each row
begin

    if new.preco_unitario is null or new.preco_unitario < 0 then
        signal sqlstate '45000'
        set message_text = 'O preço do lote não pode ser negativo!';
    end if;

end$$


DROP TRIGGER IF EXISTS trg_validar_preco_lote_update$$

create trigger trg_validar_preco_lote_update
before update on lotes
for each row
begin

    if new.preco_unitario is null or new.preco_unitario < 0 then
        signal sqlstate '45000'
        set message_text = 'O preço do lote não pode ser negativo!';
    end if;

end$$

-- PROCEDURES

DELIMITER $$

DROP PROCEDURE IF EXISTS sp_registrar_item_pedido$$

create procedure sp_registrar_item_pedido(
    in p_id_pedido int,
    in p_id_lote int,
    in p_quantidade int
)

begin

    declare v_preco decimal(10,2);
    declare v_disponivel int;
    declare v_inicio datetime;
    declare v_fim datetime;
    declare v_total decimal(10,2);

    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    start transaction;

    if p_quantidade <= 0 or p_quantidade is null then
        signal sqlstate '45000'
        set message_text = 'Quantidade deve ser maior que zero';
    end if;

    if not exists (
        select 1 from Pedidos
        where id_pedido = p_id_pedido
        and status_pedido = 'PENDENTE'
    ) then
        signal sqlstate '45000'
        set message_text = 'Pedido não encontrado ou não está pendente';
    end if;

    select preco_unitario, quantidade_disponivel,
           data_inicio_venda, data_fim_venda
    into v_preco, v_disponivel, v_inicio, v_fim
    from Lotes
    where id_lote = p_id_lote
    for update;

    if v_preco is null then
        signal sqlstate '45000'
        set message_text = 'Lote não encontrado';
    end if;

    if now() not between v_inicio and v_fim then
        signal sqlstate '45000'
        set message_text = 'Lote fora do prazo de venda';
    end if;

    if v_disponivel < p_quantidade then
        signal sqlstate '45000'
        set message_text = 'Quantidade indisponível';
    end if;

    insert into Item_pedido
    (id_pedido, id_lote, quantidade, preco_unitario)
    values
    (p_id_pedido, p_id_lote, p_quantidade, v_preco);

    select valor_total into v_total
    from Pedidos
    where id_pedido = p_id_pedido;

    set v_total = v_total + (p_quantidade * v_preco);

    update Pedidos
    set valor_total = v_total,
        taxa_servico = fn_calcular_taxa_servico(v_total)
    where id_pedido = p_id_pedido;

    -- A Trigger atualiza o estoque automaticamente.

    commit;

end$$


DROP PROCEDURE IF EXISTS sp_cancelar_pedido$$

create procedure sp_cancelar_pedido(
    in p_id_pedido int
)

begin

    if not exists (
        select 1 from Pedidos
        where id_pedido = p_id_pedido
    ) then
        signal sqlstate '45000'
        set message_text = 'Pedido não encontrado';
    end if;

    if (select status_pedido from Pedidos
        where id_pedido = p_id_pedido) = 'CANCELADO' then
        signal sqlstate '45000'
        set message_text = 'Pedido já está cancelado';
    end if;

    update Lotes l
    join (
        select id_lote, sum(quantidade) as total
        from Item_pedido
        where id_pedido = p_id_pedido
        group by id_lote
    ) i on i.id_lote = l.id_lote
    set l.quantidade_disponivel = l.quantidade_disponivel + i.total;

    update Pedidos
    set status_pedido = 'CANCELADO'
    where id_pedido = p_id_pedido;

end$$

DELIMITER ;

-- VIEWS

CREATE OR REPLACE VIEW vw_resumo_financeiro_eventos AS

SELECT
    e.titulo_evento,
    o.nome_organizador,
    SUM(i.quantidade) AS total_ingressos_vendidos,
    SUM(i.quantidade * i.preco_unitario) AS receita_bruta,
    SUM(i.quantidade * i.preco_unitario) - 
    SUM(
        CASE
            WHEN p.valor_total > 0 THEN
                p.taxa_servico *
                (i.quantidade * i.preco_unitario / p.valor_total)
            ELSE 0
        END
    ) AS receita_liquida

FROM Eventos e
INNER JOIN Organizadores o
    ON o.id_organizador = e.id_organizador
INNER JOIN Lotes l
    ON l.id_evento = e.id_evento
INNER JOIN Item_pedido i
    ON i.id_lote = l.id_lote
INNER JOIN Pedidos p
    ON p.id_pedido = i.id_pedido

WHERE p.status_pedido = 'PAGO'

GROUP BY e.id_evento, e.titulo_evento, o.nome_organizador;


CREATE OR REPLACE VIEW vw_detalhe_ingressos_participante AS

SELECT
    pa.nome_participante,
    pa.email,
    e.titulo_evento,
    l.tipo_lote,
    i.quantidade,
    p.status_pedido

FROM Participantes pa
INNER JOIN Pedidos p
    ON p.id_participante = pa.id_participante
INNER JOIN Item_pedido i
    ON i.id_pedido = p.id_pedido
INNER JOIN Lotes l
    ON l.id_lote = i.id_lote
INNER JOIN Eventos e
    ON e.id_evento = l.id_evento;

        
