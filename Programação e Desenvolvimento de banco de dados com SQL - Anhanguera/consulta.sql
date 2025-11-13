-- consulta.sql
USE Loja;

CREATE OR REPLACE VIEW vw_contas_nao_pagas AS
SELECT
    cr.idContaReceber AS ID_Conta,
    c.nome AS Nome_Cliente,
    c.cpf AS CPF_Cliente,
    cr.dataVencimento AS Data_Vencimento,
    cr.valor AS Valor_Conta
FROM ContaReceber cr
JOIN Venda v ON cr.idVenda = v.idVenda
JOIN Cliente c ON v.idCliente = c.idCliente
WHERE cr.situacao = '1';

-- Teste a view
SELECT * FROM vw_contas_nao_pagas;
