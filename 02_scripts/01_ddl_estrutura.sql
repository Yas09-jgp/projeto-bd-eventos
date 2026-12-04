use Eventos;

create database Eventos;

create table Organizadores(
	id_organizador int primary key auto_increment,
    nome_organizador varchar(100) not null,
    tipo_pessoa enum('pj', 'pf') not null,
    documento varchar(14) unique not null,
    email varchar(100) unique not null,
    telefone varchar(20)
    );
    
create table if not exists Local_evento(
	id_local_evento int primary key auto_increment,
    nome_local varchar(100) not null,
    logradouro varchar(150) not null,
    numero int not null,
    bairro varchar(100) not null,
    cidade varchar (100) not null,
    uf char(2) not null,	
    cep char(8) not null,
    capacidade_maxima int not null
);

create table Eventos(
	id_evento int primary key auto_increment,
    id_local_evento int not null,
    id_organizador int not null,
	titulo_evento varchar(100) not null,
	descricao text not null,
    categoria varchar(100) not null,
    data_inicio datetime not null,
    data_fim datetime not null,
    status_evento ENUM('Agendado','Em Andamento','Encerrado','Cancelado') NOT NULL DEFAULT 'Agendado',
    
    FOREIGN KEY (id_local_evento) REFERENCES Local_evento(id_local_evento),
    FOREIGN KEY (id_organizador) REFERENCES Organizadores(id_organizador),
    
    constraint chk_data_evento
		check (data_inicio < data_fim)
);

create table Lotes(
	id_lote int primary key auto_increment,
    id_evento int not null,
    tipo_lote varchar(20) not null,
	preco_unitario decimal(10,2) not null,
    quantidade_total int not null,
    quantidade_disponivel int not null,
    data_inicio_venda datetime not null,
    data_fim_venda datetime not null,
    
    foreign key (id_evento) references eventos(id_evento),
    
	constraint chk_preco
		check(preco_unitario >= 0),
        
	constraint chk_quantidade_total
		check(quantidade_total > 0
        AND quantidade_disponivel >= 0
        AND quantidade_disponivel <= quantidade_total),
        
	constraint chk_datas
		check(data_inicio_venda < data_fim_venda)
);

create table Participantes(
	id_participante int primary key auto_increment,
    nome_participante varchar(100) not null,
    cpf char(11) unique not null,
    email varchar(150) unique not null,
    telefone varchar (20) not null,
    data_cadastro date not null default (current_date())
);

create table Pedidos(
	id_pedido int primary key auto_increment,
    id_participante int not null,
    valor_total decimal(10,2) not null default 0,
	taxa_servico decimal(10,2) not null default 0,
    data_pedido date not null default(current_date()),
    status_pedido varchar(50) not null default'PENDENTE',
    
    foreign key (id_participante) references Participantes(id_participante),
    
    constraint chk_pedido
		check (status_pedido in (
			'PENDENTE',
            'PAGO',
            'CANCELADO',
            'ESTORNADO'
            ))
);

create table Item_pedido(
	id_item_pedido int primary key auto_increment,
    id_pedido int not null,
    id_lote int not null,
    quantidade int not null,
    preco_unitario decimal(10,2) not null,
    
    foreign key (id_pedido) references Pedidos(id_pedido),
    
    foreign key (id_lote) references Lotes(id_lote),
    
    check(quantidade > 0),
    check(preco_unitario >= 0)
);

create table Pagamento(
	id_pagamento int primary key auto_increment,
    id_pedido int unique not null ,
    metodo varchar(50) not null,
    data_confirmacao datetime not null,
    valor_liquidado decimal(10,2) not null,
    
    foreign key (id_pedido) references Pedidos(id_pedido),
    
    constraint chk_metodo_pagamento
		check (metodo in (
			'PIX',
            'Cartão de Crédito',
            'Boleto'
            )),
            
	check(valor_liquidado >= 0)
    
);

create table Log_alteracao_preco(
	id_log int primary key auto_increment,
    id_lote int not null,
    usuario varchar(100) not null,
    data_alteracao datetime not null default current_timestamp(),
    valor_antigo decimal(10,2) not null,
    valor_novo decimal(10,2) not null,
    
    foreign key(id_lote) references Lotes(id_lote)
);


CREATE INDEX idx_evento_data_status
ON Eventos (data_inicio, status_evento);

CREATE INDEX idx_pedido_participante
ON Pedidos (id_participante, data_pedido);

CREATE INDEX idx_pedido_status_data
ON Pedidos (status_pedido, data_pedido);

CREATE INDEX idx_eventos_local 
ON Eventos(id_local_evento);

CREATE INDEX idx_pagamento_pedido 
ON Pagamento(id_pedido);

-- UPDATE e DELETE

-- muda o status do evento 4 para encerrado
-- UPDATE Eventos SET status_evento = 'Encerrado' WHERE id_evento = 4;

-- muda o telefone do participante 12
-- UPDATE Participantes SET telefone = '(11) 97001-9999' WHERE id_participante = 12;

-- apaga primeiro os itens do pedido 6 e depois o pedido
-- (se apagar o pedido antes da erro por causa da chave estrangeira)
-- DELETE FROM Item_pedido WHERE id_pedido = 6;
-- DELETE FROM Pedidos WHERE id_pedido = 6;

