# 🛒 Projeto: Modelagem de Banco de Dados para E-commerce

Este projeto consiste na criação do modelo lógico e do script SQL (DDL, DML e DQL) para um sistema de e-commerce, utilizando PostgreSQL. O objetivo é aplicar conceitos avançados de bancos de dados relacionais, como o mapeamento de especialização e consultas complexas.

## 🎯 Objetivo

Implementar o projeto lógico de banco de dados, aplicando as definições de chave primária, chave estrangeira e _constraints_ para um cenário de e-commerce. O projeto demonstra a criação de esquemas, persistência de dados e consultas SQL que respondem a perguntas de negócio.

----------

## 🏗️ 1. Modelo Lógico e Refinamentos Aplicados

O modelo lógico foi mapeado a partir de um modelo EER refinado, com foco nos seguintes pontos:

### 1.1. Refinamento de Clientes (Especialização Exclusiva)

Implementado usando a técnica de **Especialização/Generalização Exclusiva**. Uma tabela genérica (`Cliente`) armazena dados comuns, enquanto as tabelas especializadas (`Cliente_PF` e `Cliente_PJ`) contêm dados específicos. A **Chave Primária** das tabelas especializadas é, ao mesmo tempo, uma **Chave Estrangeira** que referencia `Cliente.idCliente`.

### 1.2. Refinamento de Pagamento (Relacionamento N:M)

Para permitir que um **Cliente possua múltiplas Formas de Pagamento** cadastradas, foi implementada a tabela de associação (`Pagamentos_Cliente`), que resolve o relacionamento muitos-para-muitos (N:M).

### 1.3. Refinamento de Entrega

A tabela `Entrega` foi criada para armazenar o `StatusEntrega` e o `CodigoRastreio` de forma única para cada `Pedido`, garantindo o rastreamento logístico.

----------

## 📄 2. Estrutura do Esquema (DDL)

Abaixo está o resumo das tabelas criadas no esquema, incluindo suas chaves e restrições:

**Tabela**

**Chave Primária (PK)**

**Chaves Estrangeiras (FK)**

**Atributos Notáveis e Constraints**

**`Cliente`**

`idCliente` (`SERIAL`)

-

`NomeCompleto`, `Endereco`

**`Cliente_PF`**

`CPF`

`idCliente` (ref. `Cliente`)

`DataNascimento`

**`Cliente_PJ`**

`CNPJ`

`idCliente` (ref. `Cliente`)

`RazaoSocial`, `CNPJ` (`UNIQUE`)

**`Pedido`**

`idPedido` (`SERIAL`)

`idCliente` (ref. `Cliente`)

`StatusPedido`, `ValorFrete`

**`Entrega`**

`idEntrega` (`SERIAL`)

`idPedido` (ref. `Pedido`)

`StatusEntrega`, `CodigoRastreio`, `idPedido` (`UNIQUE`)

**`Produto`**

`idProduto` (`SERIAL`)

-

`NomeProduto`, `Valor`

**`Fornecedor`**

`idFornecedor` (`SERIAL`)

-

`RazaoSocial`, `CNPJ` (`UNIQUE`)

**`Vendedor`**

`idVendedor` (`SERIAL`)

-

`NomeFantasia`, `CNPJ` (`UNIQUE`)

**`Produto_Pedido`**

`idProduto_Pedido` (`SERIAL`)

`idProduto` (ref. `Produto`), `idPedido` (ref. `Pedido`)

`Quantidade`

**`Produto_Fornecedor`**

`idPf`

`idFornecedor` (ref. `Fornecedor`), `idProduto` (ref. `Produto`)

-

**`Forma_Pagamento`**

`idPagamento` (`SERIAL`)

-

`Tipo` (`UNIQUE`)

**`Pagamentos_Cliente`**

PK Composta (`idCliente`, `idPagamento`)

`idCliente` (ref. `Cliente`), `idPagamento` (ref. `Forma_Pagamento`)

`Principal`

----------

## 🔎 3. Consultas de Negócio (DQL)

O arquivo `queries.sql` contém consultas que demonstram a proficiência em DQL, utilizando: `JOIN`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY` e atributos derivados.

### Perguntas Respondidas:

1.  **Quantos pedidos foram feitos por cada cliente?**
    
    -   _Cláusulas Principais: `JOIN` e `GROUP BY`_
        
2.  **Algum vendedor também é fornecedor no sistema?**
    
    -   _Cláusulas Principais: `JOIN` (sobre a coluna `CNPJ`)_
        
3.  **Qual a relação de nomes dos fornecedores e nomes dos produtos que eles fornecem?**
    
    -   _Cláusulas Principais: Múltiplos `JOIN`s_
        
4.  **Qual o valor total (Produtos + Frete) de cada pedido, e quais pedidos de Pessoa Física (PF) tiveram valor superior a R$ 500,00?**
    
    -   _Cláusulas Principais: Atributo Derivado (`ValorTotalCalculado`), `WHERE`, `HAVING`_
        
5.  **Clientes Pessoa Jurídica (PJ) que fizeram pedidos com mais de 5 itens no total.**
    
    -   _Cláusulas Principais: `WHERE` (para PJ), `GROUP BY` e `HAVING`_
        

----------

## 📁 Conteúdo do Repositório

-   **`README.md`**: Este documento.
    
-   **`ecommerce_schema.sql`**: Script DDL para criação de todas as tabelas e restrições.
    
-   **`ecommerce_data.sql`**: Script DML para inserção dos dados de teste.
    
-   **`queries.sql`**: Script DQL contendo as consultas complexas exigidas pelo desafio.
    
