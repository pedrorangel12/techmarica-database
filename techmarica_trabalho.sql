-- ========================================
-- BANCO DE DADOS: TechMaricá 
-- Sistema de Controle de Produção
-- ========================================

-- Criação do banco de dados
CREATE DATABASE IF NOT EXISTS techmarica_db;
USE techmarica_db;

-- ========================================
-- PARTE 1: DDL - CRIAÇÃO DAS TABELAS
-- ========================================

-- Tabela de Funcionários
CREATE TABLE funcionarios (
    id_funcionario INT AUTO_INCREMENT PRIMARY KEY,
    nome_completo VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    area_atuacao ENUM('PRODUÇÃO', 'QUALIDADE', 'MANUTENÇÃO', 'ENGENHARIA', 'SUPERVISÃO') NOT NULL,
    data_admissao DATE NOT NULL,
    situacao ENUM('ATIVO', 'INATIVO') DEFAULT 'ATIVO',
    email VARCHAR(100),
    telefone VARCHAR(15)
);

-- Tabela de Máquinas
CREATE TABLE maquinas (
    id_maquina INT AUTO_INCREMENT PRIMARY KEY,
    codigo_maquina VARCHAR(20) UNIQUE NOT NULL,
    nome_maquina VARCHAR(100) NOT NULL,
    tipo_equipamento VARCHAR(50) NOT NULL,
    data_aquisicao DATE,
    status_operacional ENUM('OPERACIONAL', 'MANUTENÇÃO', 'INATIVA') DEFAULT 'OPERACIONAL',
    capacidade_diaria INT COMMENT 'Unidades que pode produzir por dia'
);

-- Tabela de Produtos
CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    codigo_interno VARCHAR(20) UNIQUE NOT NULL,
    nome_comercial VARCHAR(100) NOT NULL,
    descricao TEXT,
    id_responsavel_tecnico INT NOT NULL,
    custo_producao DECIMAL(10, 2) NOT NULL CHECK (custo_producao >= 0),
    data_cadastro DATE DEFAULT (CURRENT_DATE),
    categoria ENUM('SENSOR', 'PLACA', 'MÓDULO', 'COMPONENTE', 'SISTEMA') NOT NULL,
    FOREIGN KEY (id_responsavel_tecnico) REFERENCES funcionarios(id_funcionario)
);

-- Tabela de Ordens de Produção
CREATE TABLE ordens_producao (
    id_ordem INT AUTO_INCREMENT PRIMARY KEY,
    numero_ordem VARCHAR(20) UNIQUE NOT NULL,
    id_produto INT NOT NULL,
    id_maquina INT NOT NULL,
    id_funcionario_autorizador INT NOT NULL,
    data_inicio DATE NOT NULL,
    data_conclusao DATE,
    quantidade_planejada INT NOT NULL CHECK (quantidade_planejada > 0),
    quantidade_produzida INT DEFAULT 0,
    status_ordem ENUM('EM PRODUÇÃO', 'FINALIZADA', 'CANCELADA', 'PAUSADA') DEFAULT 'EM PRODUÇÃO',
    observacoes TEXT,
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto),
    FOREIGN KEY (id_maquina) REFERENCES maquinas(id_maquina),
    FOREIGN KEY (id_funcionario_autorizador) REFERENCES funcionarios(id_funcionario)
);

-- ========================================
-- PARTE 2: DML - INSERÇÃO DE DADOS
-- ========================================

-- Inserção de Funcionários
INSERT INTO funcionarios (nome_completo, cpf, area_atuacao, data_admissao, situacao, email, telefone) VALUES
('Carlos Eduardo Silva', '123.456.789-01', 'SUPERVISÃO', '2020-03-15', 'ATIVO', 'carlos.silva@techmarica.com.br', '(21) 98765-4321'),
('Maria Fernanda Santos', '234.567.890-12', 'ENGENHARIA', '2019-07-22', 'ATIVO', 'maria.santos@techmarica.com.br', '(21) 98765-4322'),
('João Pedro Oliveira', '345.678.901-23', 'PRODUÇÃO', '2021-01-10', 'ATIVO', 'joao.oliveira@techmarica.com.br', '(21) 98765-4323'),
('Ana Paula Rodrigues', '456.789.012-34', 'QUALIDADE', '2018-11-05', 'ATIVO', 'ana.rodrigues@techmarica.com.br', '(21) 98765-4324'),
('Roberto Carlos Mendes', '567.890.123-45', 'MANUTENÇÃO', '2022-02-28', 'INATIVO', 'roberto.mendes@techmarica.com.br', '(21) 98765-4325'),
('Juliana Alves Costa', '678.901.234-56', 'ENGENHARIA', '2020-09-14', 'ATIVO', 'juliana.costa@techmarica.com.br', '(21) 98765-4326'),
('Fernando Augusto Lima', '789.012.345-67', 'PRODUÇÃO', '2023-04-01', 'INATIVO', 'fernando.lima@techmarica.com.br', '(21) 98765-4327');

-- Inserção de Máquinas
INSERT INTO maquinas (codigo_maquina, nome_maquina, tipo_equipamento, data_aquisicao, status_operacional, capacidade_diaria) VALUES
('MAQ-001-SMT', 'Máquina de Montagem Superficial 1', 'SMT Pick and Place', '2019-05-20', 'OPERACIONAL', 5000),
('MAQ-002-SOLDER', 'Estação de Solda Automática', 'Soldering Station', '2020-08-15', 'OPERACIONAL', 3000),
('MAQ-003-TEST', 'Bancada de Testes Eletrônicos', 'Test Equipment', '2021-03-10', 'OPERACIONAL', 2000),
('MAQ-004-LASER', 'Cortadora a Laser CNC', 'Laser Cutting', '2022-11-25', 'MANUTENÇÃO', 1500);

-- Inserção de Produtos
INSERT INTO produtos (codigo_interno, nome_comercial, descricao, id_responsavel_tecnico, custo_producao, data_cadastro, categoria) VALUES
('PROD-SEN-001', 'Sensor de Temperatura TM-100', 'Sensor de temperatura digital de alta precisão para ambientes industriais', 2, 45.50, '2023-01-15', 'SENSOR'),
('PROD-PLC-002', 'Placa Controladora SmartBoard X5', 'Placa controladora com microprocessador ARM para automação residencial', 2, 128.90, '2023-03-22', 'PLACA'),
('PROD-MOD-003', 'Módulo WiFi IoT Connect', 'Módulo de conectividade WiFi para dispositivos IoT', 6, 32.75, '2023-05-10', 'MÓDULO'),
('PROD-SEN-004', 'Sensor de Proximidade ProxiTech', 'Sensor de proximidade indutivo para detecção de metais', 2, 67.20, '2023-07-18', 'SENSOR'),
('PROD-SIS-005', 'Sistema de Alarme Inteligente SafeHome', 'Sistema completo de alarme com conectividade cloud', 6, 245.00, '2023-09-05', 'SISTEMA'),
('PROD-PLC-006', 'Placa de Interface USB Universal', 'Placa de interface USB 3.0 para comunicação industrial', 2, 89.50, '2024-02-14', 'PLACA');

-- Inserção de Ordens de Produção
INSERT INTO ordens_producao (numero_ordem, id_produto, id_maquina, id_funcionario_autorizador, data_inicio, data_conclusao, quantidade_planejada, quantidade_produzida, status_ordem, observacoes) VALUES
('OP-2024-001', 1, 1, 1, '2024-01-10', '2024-01-12', 500, 500, 'FINALIZADA', 'Produção concluída sem intercorrências'),
('OP-2024-002', 2, 1, 1, '2024-02-05', '2024-02-08', 300, 300, 'FINALIZADA', 'Lote aprovado pelo controle de qualidade'),
('OP-2024-003', 3, 2, 1, '2024-03-15', '2024-03-18', 1000, 1000, 'FINALIZADA', 'Produção em lote grande, excelente rendimento'),
('OP-2024-004', 4, 3, 1, '2024-04-20', NULL, 400, 350, 'EM PRODUÇÃO', 'Produção em andamento, previsão de conclusão em 2 dias'),
('OP-2024-005', 5, 1, 1, '2024-05-10', NULL, 150, 0, 'EM PRODUÇÃO', 'Início da produção do novo sistema de alarme'),
('OP-2024-006', 1, 2, 1, '2024-06-01', '2024-06-03', 800, 800, 'FINALIZADA', 'Reposição de estoque'),
('OP-2024-007', 2, 3, 1, '2024-07-12', NULL, 250, 180, 'PAUSADA', 'Produção pausada para manutenção preventiva'),
('OP-2024-008', 6, 1, 1, '2024-08-22', '2024-08-25', 600, 600, 'FINALIZADA', 'Primeiro lote da nova placa USB'),
('OP-2024-009', 3, 2, 1, '2024-09-10', NULL, 1200, 850, 'EM PRODUÇÃO', 'Grande demanda do mercado IoT'),
('OP-2024-010', 4, 3, 1, '2024-10-15', '2024-10-18', 500, 500, 'FINALIZADA', 'Produção para exportação');

-- ========================================
-- PARTE 3: CONSULTAS SQL AVANÇADAS
-- ========================================

-- Consulta 1: Listagem completa das ordens de produção com todos os detalhes
SELECT 
    op.numero_ordem AS 'Número da Ordem',
    p.codigo_interno AS 'Código Produto',
    p.nome_comercial AS 'Nome do Produto',
    m.codigo_maquina AS 'Código Máquina',
    m.nome_maquina AS 'Nome da Máquina',
    f.nome_completo AS 'Funcionário Autorizador',
    f.area_atuacao AS 'Área',
    op.data_inicio AS 'Data Início',
    op.data_conclusao AS 'Data Conclusão',
    op.quantidade_planejada AS 'Qtd. Planejada',
    op.quantidade_produzida AS 'Qtd. Produzida',
    op.status_ordem AS 'Status',
    op.observacoes AS 'Observações'
FROM ordens_producao op
INNER JOIN produtos p ON op.id_produto = p.id_produto
INNER JOIN maquinas m ON op.id_maquina = m.id_maquina
INNER JOIN funcionarios f ON op.id_funcionario_autorizador = f.id_funcionario
ORDER BY op.data_inicio DESC;

-- Consulta 2: Funcionários inativos
SELECT 
    nome_completo AS 'Nome',
    cpf AS 'CPF',
    area_atuacao AS 'Área de Atuação',
    data_admissao AS 'Data de Admissão',
    email AS 'E-mail',
    telefone AS 'Telefone'
FROM funcionarios
WHERE situacao = 'INATIVO';

-- Consulta 3: Contagem total de produtos por responsável técnico
SELECT 
    f.nome_completo AS 'Responsável Técnico',
    f.area_atuacao AS 'Área',
    COUNT(p.id_produto) AS 'Total de Produtos',
    SUM(p.custo_producao) AS 'Custo Total de Produção',
    AVG(p.custo_producao) AS 'Custo Médio'
FROM funcionarios f
INNER JOIN produtos p ON f.id_funcionario = p.id_responsavel_tecnico
GROUP BY f.id_funcionario, f.nome_completo, f.area_atuacao
ORDER BY COUNT(p.id_produto) DESC;

-- Consulta 4: Produtos cujo nome começa com letra 'S'
SELECT 
    codigo_interno AS 'Código',
    nome_comercial AS 'Nome',
    categoria AS 'Categoria',
    custo_producao AS 'Custo',
    CONCAT('R$ ', FORMAT(custo_producao, 2, 'pt_BR')) AS 'Custo Formatado'
FROM produtos
WHERE nome_comercial LIKE 'S%'
ORDER BY nome_comercial;

-- Consulta 5: Cálculo da "idade" do produto em anos desde o cadastro
SELECT 
    codigo_interno AS 'Código',
    nome_comercial AS 'Nome do Produto',
    data_cadastro AS 'Data de Cadastro',
    TIMESTAMPDIFF(YEAR, data_cadastro, CURDATE()) AS 'Anos no Catálogo',
    TIMESTAMPDIFF(MONTH, data_cadastro, CURDATE()) AS 'Meses no Catálogo',
    DATEDIFF(CURDATE(), data_cadastro) AS 'Dias no Catálogo',
    categoria AS 'Categoria'
FROM produtos
ORDER BY data_cadastro;

-- Consulta 6: Produtos mais caros e suas ordens de produção
SELECT 
    p.nome_comercial AS 'Produto',
    p.custo_producao AS 'Custo Unitário',
    COUNT(op.id_ordem) AS 'Total de Ordens',
    SUM(op.quantidade_produzida) AS 'Total Produzido',
    SUM(op.quantidade_produzida * p.custo_producao) AS 'Valor Total Produzido'
FROM produtos p
LEFT JOIN ordens_producao op ON p.id_produto = op.id_produto
GROUP BY p.id_produto, p.nome_comercial, p.custo_producao
HAVING p.custo_producao > 50
ORDER BY p.custo_producao DESC;

-- Consulta 7: Eficiência das máquinas (total produzido por máquina)
SELECT 
    m.codigo_maquina AS 'Código',
    m.nome_maquina AS 'Nome da Máquina',
    m.tipo_equipamento AS 'Tipo',
    COUNT(op.id_ordem) AS 'Total de Ordens',
    SUM(op.quantidade_produzida) AS 'Total Produzido',
    AVG(op.quantidade_produzida) AS 'Média por Ordem',
    m.capacidade_diaria AS 'Capacidade Diária'
FROM maquinas m
LEFT JOIN ordens_producao op ON m.id_maquina = op.id_maquina
GROUP BY m.id_maquina
ORDER BY SUM(op.quantidade_produzida) DESC;

-- Consulta 8: Ordens em produção com dias decorridos
SELECT 
    op.numero_ordem AS 'Ordem',
    p.nome_comercial AS 'Produto',
    op.data_inicio AS 'Data Início',
    DATEDIFF(CURDATE(), op.data_inicio) AS 'Dias em Produção',
    op.quantidade_planejada AS 'Planejado',
    op.quantidade_produzida AS 'Produzido',
    CONCAT(ROUND((op.quantidade_produzida / op.quantidade_planejada) * 100, 2), '%') AS 'Progresso'
FROM ordens_producao op
INNER JOIN produtos p ON op.id_produto = p.id_produto
WHERE op.status_ordem = 'EM PRODUÇÃO'
ORDER BY DATEDIFF(CURDATE(), op.data_inicio) DESC;

-- Consulta 9: Análise de produção por categoria de produto
SELECT 
    p.categoria AS 'Categoria',
    COUNT(DISTINCT p.id_produto) AS 'Tipos de Produtos',
    COUNT(op.id_ordem) AS 'Total de Ordens',
    SUM(op.quantidade_produzida) AS 'Total Produzido',
    AVG(p.custo_producao) AS 'Custo Médio',
    MAX(p.custo_producao) AS 'Custo Máximo',
    MIN(p.custo_producao) AS 'Custo Mínimo'
FROM produtos p
LEFT JOIN ordens_producao op ON p.id_produto = op.id_produto
GROUP BY p.categoria
ORDER BY SUM(op.quantidade_produzida) DESC;

-- Consulta 10: Funcionários que mais autorizaram ordens
SELECT 
    f.nome_completo AS 'Funcionário',
    f.area_atuacao AS 'Área',
    COUNT(op.id_ordem) AS 'Ordens Autorizadas',
    SUM(op.quantidade_planejada) AS 'Total Planejado',
    SUM(op.quantidade_produzida) AS 'Total Produzido'
FROM funcionarios f
INNER JOIN ordens_producao op ON f.id_funcionario = op.id_funcionario_autorizador
GROUP BY f.id_funcionario
ORDER BY COUNT(op.id_ordem) DESC;

-- ========================================
-- PARTE 4: CRIAÇÃO DE VIEW
-- ========================================

-- View consolidada para gerente de produção
CREATE OR REPLACE VIEW vw_painel_producao AS
SELECT 
    op.numero_ordem AS numero_ordem,
    op.data_inicio AS data_inicio,
    op.data_conclusao AS data_conclusao,
    op.status_ordem AS status_ordem,
    p.codigo_interno AS codigo_produto,
    p.nome_comercial AS nome_produto,
    p.categoria AS categoria_produto,
    p.custo_producao AS custo_unitario,
    m.codigo_maquina AS codigo_maquina,
    m.nome_maquina AS nome_maquina,
    m.tipo_equipamento AS tipo_maquina,
    m.status_operacional AS status_maquina,
    f.nome_completo AS funcionario_responsavel,
    f.area_atuacao AS area_funcionario,
    op.quantidade_planejada AS quantidade_planejada,
    op.quantidade_produzida AS quantidade_produzida,
    (op.quantidade_produzida * p.custo_producao) AS valor_total_produzido,
    CASE 
        WHEN op.quantidade_planejada > 0 THEN 
            ROUND((op.quantidade_produzida / op.quantidade_planejada) * 100, 2)
        ELSE 0 
    END AS percentual_conclusao,
    CASE 
        WHEN op.data_conclusao IS NULL THEN 
            DATEDIFF(CURDATE(), op.data_inicio)
        ELSE 
            DATEDIFF(op.data_conclusao, op.data_inicio)
    END AS dias_producao,
    op.observacoes AS observacoes
FROM ordens_producao op
INNER JOIN produtos p ON op.id_produto = p.id_produto
INNER JOIN maquinas m ON op.id_maquina = m.id_maquina
INNER JOIN funcionarios f ON op.id_funcionario_autorizador = f.id_funcionario;

-- Exemplo de uso da view
SELECT * FROM vw_painel_producao 
WHERE status_ordem = 'EM PRODUÇÃO'
ORDER BY data_inicio DESC;

-- ========================================
-- PARTE 5: STORED PROCEDURE
-- ========================================

DELIMITER //

CREATE PROCEDURE sp_registrar_nova_ordem_producao(
    IN p_id_produto INT,
    IN p_id_funcionario INT,
    IN p_id_maquina INT,
    IN p_quantidade_planejada INT,
    OUT p_numero_ordem VARCHAR(20),
    OUT p_mensagem VARCHAR(255)
)
BEGIN
    DECLARE v_contador INT;
    DECLARE v_ano_atual VARCHAR(4);
    DECLARE v_sequencial VARCHAR(3);
    
    -- Validações
    IF NOT EXISTS (SELECT 1 FROM produtos WHERE id_produto = p_id_produto) THEN
        SET p_mensagem = 'ERRO: Produto não encontrado!';
        SET p_numero_ordem = NULL;
    ELSEIF NOT EXISTS (SELECT 1 FROM funcionarios WHERE id_funcionario = p_id_funcionario AND situacao = 'ATIVO') THEN
        SET p_mensagem = 'ERRO: Funcionário não encontrado ou inativo!';
        SET p_numero_ordem = NULL;
    ELSEIF NOT EXISTS (SELECT 1 FROM maquinas WHERE id_maquina = p_id_maquina AND status_operacional = 'OPERACIONAL') THEN
        SET p_mensagem = 'ERRO: Máquina não disponível!';
        SET p_numero_ordem = NULL;
    ELSEIF p_quantidade_planejada <= 0 THEN
        SET p_mensagem = 'ERRO: Quantidade planejada deve ser maior que zero!';
        SET p_numero_ordem = NULL;
    ELSE
        -- Gerar número da ordem automaticamente
        SET v_ano_atual = YEAR(CURDATE());
        
        SELECT COUNT(*) + 1 INTO v_contador
        FROM ordens_producao
        WHERE YEAR(data_inicio) = v_ano_atual;
        
        SET v_sequencial = LPAD(v_contador, 3, '0');
        SET p_numero_ordem = CONCAT('OP-', v_ano_atual, '-', v_sequencial);
        
        -- Inserir nova ordem de produção
        INSERT INTO ordens_producao (
            numero_ordem,
            id_produto,
            id_maquina,
            id_funcionario_autorizador,
            data_inicio,
            quantidade_planejada,
            quantidade_produzida,
            status_ordem
        ) VALUES (
            p_numero_ordem,
            p_id_produto,
            p_id_maquina,
            p_id_funcionario,
            CURDATE(),
            p_quantidade_planejada,
            0,
            'EM PRODUÇÃO'
        );
        
        SET p_mensagem = CONCAT('Ordem de produção ', p_numero_ordem, ' registrada com sucesso! Status: EM PRODUÇÃO');
    END IF;
END//

DELIMITER ;

-- Exemplo de uso da procedure
-- CALL sp_registrar_nova_ordem_producao(1, 1, 1, 500, @numero, @msg);
-- SELECT @numero AS 'Número da Ordem', @msg AS 'Mensagem';

-- ========================================
-- PARTE 6: TRIGGER
-- ========================================

DELIMITER //

CREATE TRIGGER trg_atualizar_status_ordem_finalizada
BEFORE UPDATE ON ordens_producao
FOR EACH ROW
BEGIN
    -- Se a data de conclusão está sendo preenchida pela primeira vez
    -- e o status ainda não é FINALIZADA, atualizar automaticamente
    IF NEW.data_conclusao IS NOT NULL 
       AND OLD.data_conclusao IS NULL 
       AND OLD.status_ordem != 'FINALIZADA' THEN
        SET NEW.status_ordem = 'FINALIZADA';
    END IF;
END//

DELIMITER ;

-- ========================================
-- PARTE 7: EXEMPLOS DE MANIPULAÇÃO (UPDATE/DELETE)
-- ========================================

-- Exemplo de UPDATE: Atualizar quantidade produzida
UPDATE ordens_producao 
SET quantidade_produzida = 400
WHERE numero_ordem = 'OP-2024-004';

-- Exemplo de UPDATE: Finalizar uma ordem (trigger será acionado)
UPDATE ordens_producao 
SET data_conclusao = CURDATE()
WHERE numero_ordem = 'OP-2024-005';

-- Exemplo de UPDATE: Alterar custo de produção de um produto
UPDATE produtos 
SET custo_producao = 48.90
WHERE codigo_interno = 'PROD-SEN-001';

-- Exemplo de UPDATE: Inativar funcionário
UPDATE funcionarios 
SET situacao = 'INATIVO'
WHERE id_funcionario = 5;

-- Exemplo de DELETE: Remover uma observação (caso necessário, evitar delete em produção)
-- DELETE FROM ordens_producao WHERE id_ordem = 99; -- Exemplo comentado

-- ========================================
-- PARTE 8: CONSULTAS ADICIONAIS PARA DEMONSTRAÇÃO
-- ========================================

-- Relatório mensal de produção
SELECT 
    DATE_FORMAT(data_inicio, '%Y-%m') AS 'Mês',
    COUNT(*) AS 'Total de Ordens',
    SUM(quantidade_planejada) AS 'Total Planejado',
    SUM(quantidade_produzida) AS 'Total Produzido',
    ROUND(AVG((quantidade_produzida / quantidade_planejada) * 100), 2) AS 'Eficiência Média %'
FROM ordens_producao
GROUP BY DATE_FORMAT(data_inicio, '%Y-%m')
ORDER BY DATE_FORMAT(data_inicio, '%Y-%m') DESC;

-- Produtos nunca produzidos
SELECT 
    p.codigo_interno AS 'Código',
    p.nome_comercial AS 'Nome',
    p.categoria AS 'Categoria',
    f.nome_completo AS 'Responsável Técnico'
FROM produtos p
LEFT JOIN ordens_producao op ON p.id_produto = op.id_produto
INNER JOIN funcionarios f ON p.id_responsavel_tecnico = f.id_funcionario
WHERE op.id_ordem IS NULL;

-- Máquinas com maior tempo de uso (baseado em ordens)
SELECT 
    m.codigo_maquina AS 'Código',
    m.nome_maquina AS 'Nome',
    COUNT(op.id_ordem) AS 'Ordens Executadas',
    SUM(DATEDIFF(COALESCE(op.data_conclusao, CURDATE()), op.data_inicio)) AS 'Total de Dias em Uso'
FROM maquinas m
LEFT JOIN ordens_producao op ON m.id_maquina = op.id_maquina
GROUP BY m.id_maquina
ORDER BY COUNT(op.id_ordem) DESC;

-- ========================================
-- FIM DO SCRIPT
-- ========================================
-- Banco de dados TechMaricá completo e funcional
-- Desenvolvido para controle de produção industrial
-- Inclui: DDL, DML, Consultas avançadas, Views, Procedures e Triggers