-- 1. Quais são os veículos que estão atualmente na oficina (Status diferente de Concluída)?
-- Usa: SELECT, JOIN, WHERE
SELECT 
    c.nome AS Proprietario, 
    v.placa, 
    v.marca_modelo, 
    os.status_os
FROM Ordem_Servico os
INNER JOIN Veiculo v ON os.id_veiculo = v.id_veiculo
INNER JOIN Cliente c ON v.id_cliente = c.id_cliente
WHERE os.status_os <> 'Concluída';

-- 2. Qual o valor total gasto em PEÇAS em cada Ordem de Serviço?
-- Usa: Atributo Derivado (quantidade * valor), GROUP BY, ORDER BY
SELECT 
    id_os, 
    SUM(quantidade * valor_cobrado) AS Total_Pecas
FROM OS_Peca
GROUP BY id_os
ORDER BY Total_Pecas DESC;

-- 3. Produtividade das Equipes: Quais equipes geraram mais de R$ 150,00 em serviços?
-- Usa: JOIN, GROUP BY, HAVING (Filtro por grupo)
SELECT 
    e.nome_equipe, 
    SUM(os_s.quantidade * os_s.valor_cobrado) AS Faturamento_Servicos
FROM Ordem_Servico os
INNER JOIN Equipe e ON os.id_equipe = e.id_equipe
INNER JOIN OS_Servico os_s ON os.id_os = os_s.id_os
GROUP BY e.nome_equipe
HAVING Faturamento_Servicos > 150.00;

-- 4. O Fechamento da OS (A "DRE" da Oficina): Qual o custo total (Peças + Serviços) da OS nº 1?
-- Usa: Junções complexas e soma de atributos derivados
SELECT 
    os.id_os,
    v.placa,
    (SELECT SUM(quantidade * valor_cobrado) FROM OS_Servico WHERE id_os = os.id_os) AS Total_Servicos,
    (SELECT SUM(quantidade * valor_cobrado) FROM OS_Peca WHERE id_os = os.id_os) AS Total_Pecas,
    (
      (SELECT SUM(quantidade * valor_cobrado) FROM OS_Servico WHERE id_os = os.id_os) + 
      (SELECT SUM(quantidade * valor_cobrado) FROM OS_Peca WHERE id_os = os.id_os)
    ) AS Grand_Total
FROM Ordem_Servico os
INNER JOIN Veiculo v ON os.id_veiculo = v.id_veiculo
WHERE os.id_os = 1;
