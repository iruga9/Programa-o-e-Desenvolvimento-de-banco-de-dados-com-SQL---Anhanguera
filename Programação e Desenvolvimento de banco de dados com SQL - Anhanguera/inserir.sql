-- inserir.sql
USE Loja;

-- Inserir Clientes (pelo menos 3)
INSERT INTO Cliente (nome, cpf, email, telefone) VALUES
('João Silva', '12345678901', 'joao@email.com', '11999990000'),
('Maria Souza', '23456789012', 'maria@email.com', '11988880000'),
('Carlos Lima', '34567890123', 'carlos@email.com', '11977770000');

-- Inserir Produtos (3)
INSERT INTO Produto (descricao, preco, estoque) VALUES
('Notebook', 3500.00, 10),
('Mouse Gamer', 150.00, 50),
('Teclado Mecânico', 400.00, 30);

-- Inserir Vendas (referenciando idCliente)
-- Se você não souber o id gerado, insira explicitamente os ids conforme acima (1,2,3) ou recupere com LAST_INSERT_ID() em transações.
INSERT INTO Venda (idCliente, dataVenda, valorTotal) VALUES
(1, '2025-11-01', 3650.00),
(2, '2025-11-05', 150.00),
(3, '2025-11-10', 400.00);

-- Inserir Contas a Receber (referenciando idVenda)
INSERT INTO ContaReceber (idVenda, dataVencimento, valor, situacao) VALUES
(1, '2025-11-15', 3650.00, '1'),
(2, '2025-11-20', 150.00, '3'),
(3, '2025-11-25', 400.00, '1');
