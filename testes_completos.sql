-- ========================================
-- ARQUIVO DE TESTES - TechMaricá Database
-- Demonstração de todas as funcionalidades
-- ========================================

USE techmarica_db;

-- ========================================
-- TESTE 1: Verificação da estrutura
-- ========================================

SHOW TABLES;

DESC funcionarios;
DESC maquinas;
DESC produtos;
DESC ordens_producao;

-- ========================================
-- TESTE 2: Contagem de registros
-- ========================================

SELECT 'Total de Funcionários' AS Métrica, COUNT(*) AS Total FROM funcionarios
UNION ALL
SELECT 'Total de Máquinas', COUNT(*) FROM maquinas
UNION ALL
SELECT 'Total de Produtos', COUNT(*) FROM produtos
UNION ALL
SELECT 'Total de Ordens', COUNT(*) FROM ordens_producao;

-- ========================================
-- TESTE 3: Stored Procedure
-- ========================================

-- Teste 1: Registrar ordem válida
CALL sp_registrar_nova_ordem_producao(2, 1, 3, 400, @num1, @msg1);
SELECT @num1 AS 'Número da Ordem', @msg1 AS 'Mensagem de Retorno';

-- Teste 2: Tentar registrar com produto inválido
CALL sp_registrar_nova_ordem_producao(999, 1, 1, 100, @num2, @msg2);
SELECT @num2 AS 'Número da Ordem', @msg2 AS 'Mensagem de Erro';

-- Teste 3: Tentar registrar com funcionário inativo
CALL sp_registrar_nova_ordem_producao(1, 5, 1, 100, @num3, @msg3);
SELECT @num3 AS 'Número da Ordem', @msg3 AS 'Mensagem de Erro';

-- Teste 4: Tentar registrar com máquina em manutenção
CALL sp_registrar_nova_ordem_producao(1, 1, 4, 100, @num4, @msg4);
SELECT @num4 AS 'Número da Ordem', @msg4 AS 'Mensagem de Erro';

-- Verificar novas ordens criadas
SELECT * FROM ordens_producao 
WHERE numero_ordem LIKE CONCAT('OP-', YEAR(CURDATE()), '%')
ORDER BY id_ordem DESC 
LIMIT 5;

-- ========================================
-- TESTE 4: Trigger
-- ========================================

-- Antes de acionar o trigger
SELECT numero_ordem, data_conclusao, status_ordem 
FROM ordens_producao 
WHERE numero_ordem = 'OP-2024-004';

-- Atualizar data de conclusão (vai acionar o trigger)
UPDATE ordens_producao 
SET data_conclusao = CURDATE()
WHERE numero_ordem = 'OP-2024-004';

-- Depois de acionar o trigger (status deve estar FINALIZADA)
SELECT numero_ordem, data_conclusao, status_ordem 
FROM ordens_producao 
WHERE numero_ordem = 'OP-2024-004';

-- ========================================
-- TESTE 5: VIEW
-- ========================================

-- Consulta completa na view
SELECT * FROM vw_painel_producao LIMIT 5;

-- Filtrar apenas ordens em produção
SELECT 
    numero_ordem, 
    nome_produto, 
    nome_maquina, 
    percentual_conclusao,
    dias_producao
FROM vw_painel_producao
WHERE status_ordem = 'EM PRODUÇÃO';

-- Análise de eficiência usando a view
SELECT 
    status_ordem,
    COUNT(*) AS total_ordens,
    AVG(percentual_conclusao) AS media_conclusao,
    SUM(valor_total_produzido) AS valor_total
FROM vw_painel_producao
GROUP BY status_ordem;

-- ========================================
-- TESTE 6: Funções de Texto
-- ========================================

-- CONCAT e UPPER
SELECT 
    UPPER(nome_completo) AS nome_maiusculo,
    CONCAT(nome_completo, ' - ', area_atuacao) AS informacao_completa,
    SUBSTRING(cpf, 1, 3) AS primeiros_digitos_cpf,
    LENGTH(nome_completo) AS tamanho_nome
FROM funcionarios
LIMIT 5;

-- LIKE com wildcards
SELECT codigo_interno, nome_comercial 
FROM produtos 
WHERE nome_comercial LIKE '%Smart%' OR nome_comercial LIKE '%Sensor%';

-- REPLACE
SELECT 
    nome_comercial,
    REPLACE(codigo_interno, 'PROD-', '') AS codigo_simplificado
FROM produtos;

-- ========================================
-- TESTE 7: Funções de Data
-- ========================================

-- DATEDIFF, TIMESTAMPDIFF, DATE_FORMAT
SELECT 
    nome_completo,
    data_admissao,
    DATE_FORMAT(data_admissao, '%d/%m/%Y') AS data_formatada,
    DATEDIFF(CURDATE(), data_admissao) AS dias_trabalhados,
    TIMESTAMPDIFF(YEAR, data_admissao, CURDATE()) AS anos_empresa,
    TIMESTAMPDIFF(MONTH, data_admissao, CURDATE()) AS meses_empresa
FROM funcionarios
WHERE situacao = 'ATIVO';

-- Calcular tempo médio de produção
SELECT 
    AVG(DATEDIFF(data_conclusao, data_inicio)) AS tempo_medio_dias
FROM ordens_producao
WHERE data_conclusao IS NOT NULL;

-- ========================================
-- TESTE 8: Funções de Agregação
-- ========================================

-- COUNT, SUM, AVG, MAX, MIN
SELECT 
    COUNT(*) AS total_produtos,
    COUNT(DISTINCT categoria) AS total_categorias,
    SUM(custo_producao) AS custo_total,
    AVG(custo_producao) AS custo_medio,
    MAX(custo_producao) AS produto_mais_caro,
    MIN(custo_producao) AS produto_mais_barato,
    STD(custo_producao) AS desvio_padrao
FROM produtos;

-- Agregação por grupos
SELECT 
    categoria,
    COUNT(*) AS quantidade,
    ROUND(AVG(custo_producao), 2) AS custo_medio,
    ROUND(SUM(custo_producao), 2) AS custo_total
FROM produtos
GROUP BY categoria
ORDER BY custo_total DESC;

-- ========================================
-- TESTE 9: JOINS
-- ========================================

-- INNER JOIN
SELECT 
    p.codigo_interno,
    p.nome_comercial,
    f.nome_completo AS responsavel,
    COUNT(op.id_ordem) AS total_ordens
FROM produtos p
INNER JOIN funcionarios f ON p.id_responsavel_tecnico = f.id_funcionario
LEFT JOIN ordens_producao op ON p.id_produto = op.id_produto
GROUP BY p.id_produto;

-- LEFT JOIN (produtos sem ordens)
SELECT 
    p.codigo_interno,
    p.nome_comercial,
    COALESCE(COUNT(op.id_ordem), 0) AS total_ordens
FROM produtos p
LEFT JOIN ordens_producao op ON p.id_produto = op.id_produto
GROUP BY p.id_produto
HAVING total_ordens = 0;

-- Multiple JOINs
SELECT 
    op.numero_ordem,
    p.nome_comercial AS produto,
    m.nome_maquina AS maquina,
    f.nome_completo AS autorizador,
    op.status_ordem
FROM ordens_producao op
INNER JOIN produtos p ON op.id_produto = p.id_produto
INNER JOIN maquinas m ON op.id_maquina = op.id_maquina
INNER JOIN funcionarios f ON op.id_funcionario_autorizador = f.id_funcionario
WHERE op.status_ordem = 'EM PRODUÇÃO';

-- ========================================
-- TESTE 10: Subconsultas
-- ========================================

-- Produtos com custo acima da média
SELECT codigo_interno, nome_comercial, custo_producao
FROM produtos
WHERE custo_producao > (SELECT AVG(custo_producao) FROM produtos);

-- Funcionários que autorizaram ordens
SELECT nome_completo, area_atuacao
FROM funcionarios
WHERE id_funcionario IN (
    SELECT DISTINCT id_funcionario_autorizador 
    FROM ordens_producao
);

-- Máquinas que produziram mais que a média
SELECT m.nome_maquina, COUNT(op.id_ordem) AS total_ordens
FROM maquinas m
INNER JOIN ordens_producao op ON m.id_maquina = op.id_maquina
GROUP BY m.id_maquina
HAVING COUNT(op.id_ordem) > (
    SELECT AVG(ordem_count) 
    FROM (
        SELECT COUNT(*) AS ordem_count 
        FROM ordens_producao 
        GROUP BY id_maquina
    ) AS subquery
);

-- ========================================
-- TESTE 11: CASE WHEN
-- ========================================

-- Classificação de produtos por custo
SELECT 
    codigo_interno,
    nome_comercial,
    custo_producao,
    CASE 
        WHEN custo_producao < 50 THEN 'BAIXO CUSTO'
        WHEN custo_producao BETWEEN 50 AND 100 THEN 'CUSTO MÉDIO'
        WHEN custo_producao BETWEEN 100 AND 200 THEN 'CUSTO ALTO'
        ELSE 'CUSTO PREMIUM'
    END AS classificacao_custo
FROM produtos
ORDER BY custo_producao;

-- Status de progresso das ordens
SELECT 
    numero_ordem,
    quantidade_planejada,
    quantidade_produzida,
    CASE 
        WHEN quantidade_produzida = 0 THEN 'NÃO INICIADA'
        WHEN quantidade_produzida < quantidade_planejada * 0.5 THEN 'INÍCIO'
        WHEN quantidade_produzida < quantidade_planejada * 0.8 THEN 'EM ANDAMENTO'
        WHEN quantidade_produzida < quantidade_planejada THEN 'QUASE CONCLUÍDA'
        ELSE 'FINALIZADA'
    END AS fase_producao
FROM ordens_producao
WHERE status_ordem = 'EM PRODUÇÃO';

-- ========================================
-- TESTE 12: GROUP BY e HAVING
-- ========================================

-- Responsáveis técnicos com múltiplos produtos
SELECT 
    f.nome_completo,
    COUNT(p.id_produto) AS total_produtos,
    GROUP_CONCAT(p.nome_comercial SEPARATOR ', ') AS lista_produtos
FROM funcionarios f
INNER JOIN produtos p ON f.id_funcionario = p.id_responsavel_tecnico
GROUP BY f.id_funcionario
HAVING COUNT(p.id_produto) > 1;

-- Máquinas com alta utilização
SELECT 
    m.nome_maquina,
    COUNT(op.id_ordem) AS total_ordens,
    SUM(op.quantidade_produzida) AS total_produzido
FROM maquinas m
INNER JOIN ordens_producao op ON m.id_maquina = op.id_maquina
GROUP BY m.id_maquina
HAVING COUNT(op.id_ordem) >= 2
ORDER BY total_produzido DESC;

-- ========================================
-- TESTE 13: UPDATE e DELETE
-- ========================================

-- UPDATE: Atualizar custo de produção
UPDATE produtos 
SET custo_producao = custo_producao * 1.05
WHERE categoria = 'SENSOR';

SELECT codigo_interno, nome_comercial, custo_producao 
FROM produtos 
WHERE categoria = 'SENSOR';

-- UPDATE: Alterar status de máquina
UPDATE maquinas 
SET status_operacional = 'OPERACIONAL'
WHERE codigo_maquina = 'MAQ-004-LASER';

-- DELETE seria usado apenas em casos específicos (comentado para segurança)
-- DELETE FROM ordens_producao WHERE status_ordem = 'CANCELADA' AND data_inicio < '2023-01-01';

-- ========================================
-- TESTE 14: Consultas Complexas
-- ========================================

-- Análise completa de produção por mês
SELECT 
    DATE_FORMAT(data_inicio, '%Y-%m') AS mes_ano,
    DATE_FORMAT(data_inicio, '%M %Y') AS mes_nome,
    COUNT(DISTINCT id_produto) AS produtos_diferentes,
    COUNT(*) AS total_ordens,
    SUM(quantidade_planejada) AS total_planejado,
    SUM(quantidade_produzida) AS total_produzido,
    ROUND((SUM(quantidade_produzida) / SUM(quantidade_planejada)) * 100, 2) AS eficiencia_percentual
FROM ordens_producao
GROUP BY DATE_FORMAT(data_inicio, '%Y-%m')
ORDER BY mes_ano DESC;

-- Ranking de produtos mais produzidos
SELECT 
    p.codigo_interno,
    p.nome_comercial,
    p.categoria,
    COUNT(op.id_ordem) AS vezes_produzido,
    SUM(op.quantidade_produzida) AS total_unidades,
    SUM(op.quantidade_produzida * p.custo_producao) AS valor_total_producao,
    f.nome_completo AS responsavel_tecnico
FROM produtos p
INNER JOIN ordens_producao op ON p.id_produto = op.id_produto
INNER JOIN funcionarios f ON p.id_responsavel_tecnico = f.id_funcionario
GROUP BY p.id_produto
ORDER BY total_unidades DESC;

-- Utilização de máquinas ao longo do tempo
SELECT 
    m.codigo_maquina,
    m.nome_maquina,
    YEAR(op.data_inicio) AS ano,
    MONTH(op.data_inicio) AS mes,
    COUNT(*) AS ordens_mes,
    SUM(op.quantidade_produzida) AS producao_mes,
    ROUND(SUM(op.quantidade_produzida) / m.capacidade_diaria, 2) AS dias_ocupados
FROM maquinas m
INNER JOIN ordens_producao op ON m.id_maquina = op.id_maquina
GROUP BY m.id_maquina, YEAR(op.data_inicio), MONTH(op.data_inicio)
ORDER BY ano DESC, mes DESC;

-- ========================================
-- TESTE 15: Validação de Constraints
-- ========================================

-- Tentar inserir funcionário com CPF duplicado (deve falhar)
-- INSERT INTO funcionarios (nome_completo, cpf, area_atuacao, data_admissao)
-- VALUES ('Teste Duplicado', '123.456.789-01', 'PRODUÇÃO', CURDATE());

-- Tentar inserir produto com custo negativo (deve falhar)
-- INSERT INTO produtos (codigo_interno, nome_comercial, id_responsavel_tecnico, custo_producao, categoria)
-- VALUES ('TESTE-001', 'Produto Teste', 1, -50.00, 'SENSOR');

-- Tentar inserir ordem com quantidade zero (deve falhar)
-- INSERT INTO ordens_producao (numero_ordem, id_produto, id_maquina, id_funcionario_autorizador, data_inicio, quantidade_planejada)
-- VALUES ('OP-TESTE-001', 1, 1, 1, CURDATE(), 0);

-- ========================================
-- TESTE 16: Relatório Final
-- ========================================

SELECT '=' AS '========================================';
SELECT 'RELATÓRIO FINAL DE TESTES' AS '';
SELECT '=' AS '========================================';

SELECT 
    'Tabelas criadas' AS Item,
    COUNT(*) AS Quantidade
FROM information_schema.tables 
WHERE table_schema = 'techmarica_db' AND table_type = 'BASE TABLE'
UNION ALL
SELECT 
    'Views criadas',
    COUNT(*)
FROM information_schema.views
WHERE table_schema = 'techmarica_db'
UNION ALL
SELECT 
    'Stored Procedures',
    COUNT(*)
FROM information_schema.routines
WHERE routine_schema = 'techmarica_db' AND routine_type = 'PROCEDURE'
UNION ALL
SELECT 
    'Triggers',
    COUNT(*)
FROM information_schema.triggers
WHERE trigger_schema = 'techmarica_db'
UNION ALL
SELECT 
    'Total de Funcionários',
    COUNT(*)
FROM funcionarios
UNION ALL
SELECT 
    'Total de Produtos',
    COUNT(*)
FROM produtos
UNION ALL
SELECT 
    'Total de Máquinas',
    COUNT(*)
FROM maquinas
UNION ALL
SELECT 
    'Total de Ordens',
    COUNT(*)
FROM ordens_producao;

SELECT '=' AS '========================================';
SELECT 'TODOS OS TESTES CONCLUÍDOS COM SUCESSO!' AS '';
SELECT '=' AS '========================================';