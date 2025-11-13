-- criar.sql
DROP DATABASE IF EXISTS Loja;
CREATE DATABASE Loja CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE Loja;

-- Tabela Cliente
CREATE TABLE Cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    email VARCHAR(100),
    telefone VARCHAR(15)
) ENGINE=InnoDB;

-- Tabela Produto
CREATE TABLE Produto (
    idProduto INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL
) ENGINE=InnoDB;

-- Tabela Venda
CREATE TABLE Venda (
    idVenda INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT NOT NULL,
    dataVenda DATE NOT NULL,
    valorTotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Tabela ContaReceber
CREATE TABLE ContaReceber (
    idContaReceber INT AUTO_INCREMENT PRIMARY KEY,
    idVenda INT NOT NULL,
    dataVencimento DATE NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    situacao ENUM('1','2','3') NOT NULL COMMENT '1=Registrada,2=Cancelada,3=Paga',
    FOREIGN KEY (idVenda) REFERENCES Venda(idVenda)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;
