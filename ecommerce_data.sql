-- 1. CLIENTE (Generalização)
INSERT INTO Cliente (NomeCompleto, Endereco) VALUES 
('Ana Souza', 'Rua das Flores, 100, São Paulo/SP'), -- idCliente = 1 (PF)
('Bruno Martins', 'Av. Central, 50, Rio de Janeiro/RJ'), -- idCliente = 2 (PF)
('TechSolutions Comércio Ltda', 'Rua da Tecnologia, 300, São Paulo/SP'), -- idCliente = 3 (PJ)
('Alimentos Frescos SA', 'Estrada Velha, 45, Belo Horizonte/MG'); -- idCliente = 4 (PJ)

-- CLIENTE_PF (Especialização)
INSERT INTO Cliente_PF (CPF, DataNascimento, idCliente) VALUES
('1112223344', '1990-01-15', 1),
('55566677788', '1985-05-20', 2);

-- CLIENTE_PJ (Especialização)
INSERT INTO Cliente_PJ (CNPJ, RazaoSocial, idCliente) VALUES
('0001112220001', 'TechSolutions Comércio', 3),
('9998887770001', 'Alimentos Frescos SA', 4);



-- 2. FORMA_PAGAMENTO
INSERT INTO Forma_Pagamento (Tipo) VALUES
('Cartão de Crédito'), -- idPagamento = 1
('Boleto'), -- idPagamento = 2
('PIX'); -- idPagamento = 3

-- PAGAMENTOS_CLIENTE (Associação Cliente x Pagamento)
INSERT INTO Pagamentos_Cliente (idCliente, idPagamento, Principal) VALUES
(1, 1, TRUE),  -- Ana usa Cartão
(1, 3, FALSE), -- Ana também usa PIX
(3, 2, TRUE),  -- TechSolutions usa Boleto
(4, 3, TRUE);  -- Alimentos Frescos usa PIX


-- 3. FORNECEDOR
INSERT INTO Fornecedor (RazaoSocial, CNPJ, Contato) VALUES
('Distribuidora Alfa', '10101010000111', 'contato@alfa.com'), -- idFornecedor = 1
('Logística Beta', '20202020000122', 'suporte@beta.com'); -- idFornecedor = 2

-- 4. VENDEDOR
INSERT INTO Vendedor (NomeFantasia, CNPJ, Endereco, Contato) VALUES
('Loja Gamma', '30303030000133', 'Rua C, 10', 'vendas@gamma.com'), -- idVendedor = 1
('Distribuidora Alfa', '10101010000111', 'Rua X, 5', 'vendas@alfa.com'); -- idVendedor = 2 (Este CNPJ é igual ao do Fornecedor 1)


-- 5. PRODUTO
INSERT INTO Produto (NomeProduto, Categoria, Valor) VALUES
('Mouse Gamer', 'Eletrônicos', 150.00),  -- idProduto = 1
('Teclado Mecânico', 'Eletrônicos', 450.00), -- idProduto = 2
('Cadeira Ergonômica', 'Móveis', 800.00), -- idProduto = 3
('Café Gourmet', 'Alimentos', 30.00), -- idProduto = 4
('Chá de Ervas', 'Alimentos', 20.00); -- idProduto = 5

-- PRODUTO_FORNECEDOR (Relação de Fornecimento)
INSERT INTO Produto_Fornecedor (idPf, idFornecedor, idProduto) VALUES
(1, 1, 1), -- Alfa fornece Mouse
(2, 1, 2), -- Alfa fornece Teclado
(3, 2, 3), -- Beta fornece Cadeira
(4, 2, 4); -- Beta fornece Café


-- 6. PEDIDO
INSERT INTO Pedido (idCliente, StatusPedido, ValorFrete) VALUES
(1, 'Confirmado', 15.00),  -- idPedido = 1 (Ana, valor total baixo)
(2, 'Enviado', 25.00),     -- idPedido = 2 (Bruno, valor total alto)
(1, 'Cancelado', 10.00),   -- idPedido = 3 (Ana, 2º pedido)
(4, 'Confirmado', 50.00),  -- idPedido = 4 (Alimentos Frescos, 1º pedido)
(2, 'Entregue', 20.00);    -- idPedido = 5 (Bruno, 2º pedido)

-- PRODUTO_PEDIDO (Itens do Pedido)

-- Pedido 1 (Ana)
INSERT INTO Produto_Pedido (idProduto, idPedido, Quantidade) VALUES
(1, 1, 2), -- 2 Mouse Gamer (300.00)
(5, 1, 1); -- 1 Chá de Ervas (20.00)
-- Total Pedido 1: 320.00 + 15.00 frete = 335.00

-- Pedido 2 (Bruno)
INSERT INTO Produto_Pedido (idProduto, idPedido, Quantidade) VALUES
(2, 2, 1), -- 1 Teclado (450.00)
(3, 2, 1); -- 1 Cadeira (800.00)
-- Total Pedido 2: 1250.00 + 25.00 frete = 1275.00 (Usado para filtro > R$ 500,00)

-- Pedido 4 (Alimentos Frescos)
INSERT INTO Produto_Pedido (idProduto, idPedido, Quantidade) VALUES
(4, 4, 10), -- 10 Café Gourmet
(5, 4, 5);  -- 5 Chá de Ervas
-- Total de itens: 15 (Para testar HAVING > 3 itens)

-- Pedido 5 (Bruno)
INSERT INTO Produto_Pedido (idProduto, idPedido, Quantidade) VALUES
(1, 5, 1);
-- Total de itens: 1