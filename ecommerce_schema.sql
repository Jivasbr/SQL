-- public.cliente definição

-- Drop table

-- DROP TABLE public.cliente;

CREATE TABLE public.cliente ( idcliente serial4 NOT NULL, nomecompleto varchar(255) NOT NULL, endereco varchar(255) NOT NULL, CONSTRAINT cliente_pkey PRIMARY KEY (idcliente));

-- Permissions

ALTER TABLE public.cliente OWNER TO postgres;
GRANT ALL ON TABLE public.cliente TO postgres;


-- public.forma_pagamento definição

-- Drop table

-- DROP TABLE public.forma_pagamento;

CREATE TABLE public.forma_pagamento ( idpagamento serial4 NOT NULL, tipo varchar(45) NOT NULL, CONSTRAINT forma_pagamento_pkey PRIMARY KEY (idpagamento), CONSTRAINT forma_pagamento_tipo_key UNIQUE (tipo));

-- Permissions

ALTER TABLE public.forma_pagamento OWNER TO postgres;
GRANT ALL ON TABLE public.forma_pagamento TO postgres;


-- public.fornecedor definição

-- Drop table

-- DROP TABLE public.fornecedor;

CREATE TABLE public.fornecedor ( idfornecedor serial4 NOT NULL, razaosocial varchar(255) NOT NULL, cnpj bpchar(14) NOT NULL, contato varchar(100) NULL, CONSTRAINT fornecedor_cnpj_key UNIQUE (cnpj), CONSTRAINT fornecedor_pkey PRIMARY KEY (idfornecedor));

-- Permissions

ALTER TABLE public.fornecedor OWNER TO postgres;
GRANT ALL ON TABLE public.fornecedor TO postgres;


-- public.produto definição

-- Drop table

-- DROP TABLE public.produto;

CREATE TABLE public.produto ( idproduto serial4 NOT NULL, nomeproduto varchar(255) NOT NULL, categoria varchar(50) NULL, descricao text NULL, valor numeric(10, 2) NOT NULL, CONSTRAINT produto_pkey PRIMARY KEY (idproduto));

-- Permissions

ALTER TABLE public.produto OWNER TO postgres;
GRANT ALL ON TABLE public.produto TO postgres;


-- public.vendedor definição

-- Drop table

-- DROP TABLE public.vendedor;

CREATE TABLE public.vendedor ( idvendedor serial4 NOT NULL, nomefantasia varchar(255) NOT NULL, cnpj bpchar(14) NOT NULL, endereco varchar(255) NULL, contato varchar(100) NULL, CONSTRAINT vendedor_cnpj_key UNIQUE (cnpj), CONSTRAINT vendedor_pkey PRIMARY KEY (idvendedor));

-- Permissions

ALTER TABLE public.vendedor OWNER TO postgres;
GRANT ALL ON TABLE public.vendedor TO postgres;


-- public.cliente_pf definição

-- Drop table

-- DROP TABLE public.cliente_pf;

CREATE TABLE public.cliente_pf ( cpf bpchar(11) NOT NULL, datanascimento date NULL, idcliente int4 NOT NULL, CONSTRAINT cliente_pf_pkey PRIMARY KEY (cpf), CONSTRAINT fk_cliente_pf FOREIGN KEY (idcliente) REFERENCES public.cliente(idcliente));

-- Permissions

ALTER TABLE public.cliente_pf OWNER TO postgres;
GRANT ALL ON TABLE public.cliente_pf TO postgres;


-- public.cliente_pj definição

-- Drop table

-- DROP TABLE public.cliente_pj;

CREATE TABLE public.cliente_pj ( cnpj bpchar(14) NOT NULL, razaosocial varchar(255) NOT NULL, nomefantasia varchar(255) NULL, idcliente int4 NOT NULL, CONSTRAINT cliente_pj_pkey PRIMARY KEY (cnpj), CONSTRAINT fk_cliente_pj FOREIGN KEY (idcliente) REFERENCES public.cliente(idcliente));

-- Permissions

ALTER TABLE public.cliente_pj OWNER TO postgres;
GRANT ALL ON TABLE public.cliente_pj TO postgres;


-- public.pagamentos_cliente definição

-- Drop table

-- DROP TABLE public.pagamentos_cliente;

CREATE TABLE public.pagamentos_cliente ( idcliente int4 NOT NULL, idpagamento int4 NOT NULL, principal bool DEFAULT false NULL, CONSTRAINT pagamentos_cliente_pkey PRIMARY KEY (idcliente, idpagamento), CONSTRAINT fk_pc_cliente FOREIGN KEY (idcliente) REFERENCES public.cliente(idcliente), CONSTRAINT fk_pc_pagamento FOREIGN KEY (idpagamento) REFERENCES public.forma_pagamento(idpagamento));

-- Permissions

ALTER TABLE public.pagamentos_cliente OWNER TO postgres;
GRANT ALL ON TABLE public.pagamentos_cliente TO postgres;


-- public.pedido definição

-- Drop table

-- DROP TABLE public.pedido;

CREATE TABLE public.pedido ( idpedido serial4 NOT NULL, idcliente int4 NOT NULL, statuspedido varchar(50) DEFAULT 'Em processamento'::character varying NULL, descricaopedido varchar(255) NULL, valorfrete numeric(10, 2) DEFAULT 0 NULL, CONSTRAINT pedido_pkey PRIMARY KEY (idpedido), CONSTRAINT fk_pedido_cliente FOREIGN KEY (idcliente) REFERENCES public.cliente(idcliente));

-- Permissions

ALTER TABLE public.pedido OWNER TO postgres;
GRANT ALL ON TABLE public.pedido TO postgres;


-- public.produto_fornecedor definição

-- Drop table

-- DROP TABLE public.produto_fornecedor;

CREATE TABLE public.produto_fornecedor ( idpf int4 NOT NULL, idfornecedor int4 NOT NULL, idproduto int4 NOT NULL, CONSTRAINT produto_fornecedor_pkey PRIMARY KEY (idpf), CONSTRAINT fk_pf_fornecedor FOREIGN KEY (idfornecedor) REFERENCES public.fornecedor(idfornecedor), CONSTRAINT fk_pf_produto FOREIGN KEY (idproduto) REFERENCES public.produto(idproduto));

-- Permissions

ALTER TABLE public.produto_fornecedor OWNER TO postgres;
GRANT ALL ON TABLE public.produto_fornecedor TO postgres;


-- public.produto_pedido definição

-- Drop table

-- DROP TABLE public.produto_pedido;

CREATE TABLE public.produto_pedido ( idproduto_pedido serial4 NOT NULL, idproduto int4 NOT NULL, idpedido int4 NOT NULL, quantidade int4 DEFAULT 1 NULL, status varchar(50) NULL, CONSTRAINT produto_pedido_pkey PRIMARY KEY (idproduto_pedido), CONSTRAINT fk_pp_pedido FOREIGN KEY (idpedido) REFERENCES public.pedido(idpedido), CONSTRAINT fk_pp_produto FOREIGN KEY (idproduto) REFERENCES public.produto(idproduto));

-- Permissions

ALTER TABLE public.produto_pedido OWNER TO postgres;
GRANT ALL ON TABLE public.produto_pedido TO postgres;


-- public.entrega definição

-- Drop table

-- DROP TABLE public.entrega;

CREATE TABLE public.entrega ( identrega serial4 NOT NULL, idpedido int4 NOT NULL, statusentrega varchar(50) NOT NULL, codigorastreio varchar(50) NULL, dataprevisaoentrega date NULL, CONSTRAINT entrega_pkey PRIMARY KEY (identrega), CONSTRAINT uk_entrega_pedido UNIQUE (idpedido), CONSTRAINT fk_entrega_pedido FOREIGN KEY (idpedido) REFERENCES public.pedido(idpedido));

-- Permissions

ALTER TABLE public.entrega OWNER TO postgres;
GRANT ALL ON TABLE public.entrega TO postgres;