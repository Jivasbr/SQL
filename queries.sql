-- Quantos pedidos foram feitos por cada cliente? 
SELECT C.NomeCompleto, COUNT(P.idPedido) AS TotalPedidos
FROM Cliente C
JOIN Pedido P ON C.idCliente = P.idCliente
GROUP BY C.idCliente
ORDER BY TotalPedidos DESC;

-- Algum vendedor também é fornecedor? (Assumindo que CPF ou CNPJ são usados para identificação em ambas as tabelas)

-- Se Vendedor e Fornecedor possuem uma chave de negócio comum (ex: CNPJ)
SELECT F.RazaoSocial AS NomeComum
FROM Fornecedor F
JOIN Vendedor V ON F.CNPJ = V.CNPJ;