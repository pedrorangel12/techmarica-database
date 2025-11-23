# 🏭 TechMaricá Indústria Eletrônica S.A.
## Sistema de Controle de Produção - Banco de Dados

![Status](https://img.shields.io/badge/Status-Completo-success)
![SQL](https://img.shields.io/badge/SQL-MySQL-blue)
![Versão](https://img.shields.io/badge/Versão-1.0-orange)

---

## 📋 Sumário

- [Sobre o Projeto](#sobre-o-projeto)
- [Estrutura do Banco de Dados](#estrutura-do-banco-de-dados)
- [Instalação e Configuração](#instalação-e-configuração)
- [Funcionalidades Implementadas](#funcionalidades-implementadas)
- [Exemplos de Uso](#exemplos-de-uso)
- [Consultas Disponíveis](#consultas-disponíveis)
- [Autor](#autor)

---

## 🎯 Sobre o Projeto

Este projeto implementa um **banco de dados relacional completo** para gerenciar o setor de produção da **TechMaricá Indústria Eletrônica S.A.**, empresa especializada na fabricação de equipamentos eletrônicos como sensores, placas de circuito e módulos inteligentes.

### Objetivos

- Controlar produtos fabricados
- Gerenciar funcionários e suas áreas de atuação
- Monitorar máquinas de produção
- Registrar e acompanhar ordens de produção
- Gerar relatórios gerenciais automatizados

---

## 🗂️ Estrutura do Banco de Dados

### Diagrama Entidade-Relacionamento

```
┌─────────────────┐         ┌──────────────────┐
│   FUNCIONARIOS  │         │     PRODUTOS     │
├─────────────────┤         ├──────────────────┤
│ id_funcionario  │◄───┐    │ id_produto       │
│ nome_completo   │    │    │ codigo_interno   │
│ cpf             │    │    │ nome_comercial   │
│ area_atuacao    │    │    │ descricao        │
│ data_admissao   │    │    │ id_resp_tecnico  │──┐
│ situacao        │    │    │ custo_producao   │  │
│ email           │    │    │ data_cadastro    │  │
│ telefone        │    │    │ categoria        │  │
└─────────────────┘    │    └──────────────────┘  │
         ▲             │              ▲            │
         │             │              │            │
         │             │              │            │
         │             └──────────────┘            │
         │                                         │
         │                                         │
         │    ┌──────────────────────┐            │
         │    │  ORDENS_PRODUCAO     │            │
         │    ├──────────────────────┤            │
         └────┤ id_ordem             │            │
              │ numero_ordem         │            │
         ┌────┤ id_produto           │◄───────────┘
         │    │ id_maquina           │
         │    │ id_func_autorizador  │
         │    │ data_inicio          │
         │    │ data_conclusao       │
         │    │ qtd_planejada        │
         │    │ qtd_produzida        │
         │    │ status_ordem         │
         │    │ observacoes          │
         │    └──────────────────────┘
         │              ▲
         │              │
         │    ┌─────────────────┐
         │    │    MAQUINAS     │
         │    ├─────────────────┤
         └────┤ id_maquina      │
              │ codigo_maquina  │
              │ nome_maquina    │
              │ tipo_equipamento│
              │ data_aquisicao  │
              │ status_operac.  │
              │ capacidade_diaria│
              └─────────────────┘
```

### Tabelas

#### 1️⃣ FUNCIONARIOS
Armazena dados dos colaboradores da empresa.

| Campo | Tipo | Descrição |
|-------|------|-----------|
| id_funcionario | INT (PK) | Identificador único |
| nome_completo | VARCHAR(100) | Nome do funcionário |
| cpf | VARCHAR(14) UNIQUE | CPF único |
| area_atuacao | ENUM | Área de trabalho |
| data_admissao | DATE | Data de contratação |
| situacao | ENUM | ATIVO ou INATIVO |
| email | VARCHAR(100) | E-mail corporativo |
| telefone | VARCHAR(15) | Telefone de contato |

#### 2️⃣ MAQUINAS
Controla os equipamentos de produção.

| Campo | Tipo | Descrição |
|-------|------|-----------|
| id_maquina | INT (PK) | Identificador único |
| codigo_maquina | VARCHAR(20) UNIQUE | Código interno |
| nome_maquina | VARCHAR(100) | Nome do equipamento |
| tipo_equipamento | VARCHAR(50) | Tipo de máquina |
| data_aquisicao | DATE | Data de compra |
| status_operacional | ENUM | Estado atual |
| capacidade_diaria | INT | Unidades/dia |

#### 3️⃣ PRODUTOS
Catálogo de produtos fabricados.

| Campo | Tipo | Descrição |
|-------|------|-----------|
| id_produto | INT (PK) | Identificador único |
| codigo_interno | VARCHAR(20) UNIQUE | Código do produto |
| nome_comercial | VARCHAR(100) | Nome comercial |
| descricao | TEXT | Descrição detalhada |
| id_responsavel_tecnico | INT (FK) | Responsável técnico |
| custo_producao | DECIMAL(10,2) | Custo unitário |
| data_cadastro | DATE | Data de cadastro |
| categoria | ENUM | Tipo de produto |

#### 4️⃣ ORDENS_PRODUCAO
Registra as ordens de fabricação.

| Campo | Tipo | Descrição |
|-------|------|-----------|
| id_ordem | INT (PK) | Identificador único |
| numero_ordem | VARCHAR(20) UNIQUE | Número da OP |
| id_produto | INT (FK) | Produto a produzir |
| id_maquina | INT (FK) | Máquina utilizada |
| id_funcionario_autorizador | INT (FK) | Quem autorizou |
| data_inicio | DATE | Início da produção |
| data_conclusao | DATE | Fim da produção |
| quantidade_planejada | INT | Meta de produção |
| quantidade_produzida | INT | Quantidade real |
| status_ordem | ENUM | Estado atual |
| observacoes | TEXT | Observações |

---

## 🚀 Instalação e Configuração

### Pré-requisitos

- MySQL Server 8.0 ou superior
- MySQL Workbench (opcional, para interface gráfica)
- Cliente MySQL via terminal

### Passo a Passo

1. **Clone o repositório**
```bash
git clone https://github.com/pedrorangel12/techmarica-database.git
cd techmarica-database
```

2. **Acesse o MySQL**
```bash
mysql -u root -p
```

3. **Execute o script**
```sql
SOURCE techmarica_database.sql;
```

4. **Verifique a instalação**
```sql
USE techmarica_db;
SHOW TABLES;
```

Você deve ver 4 tabelas:
- funcionarios
- maquinas
- produtos
- ordens_producao

---

## ✨ Funcionalidades Implementadas

### ✅ DDL (Data Definition Language)

- [x] Criação de 4 tabelas com relacionamentos
- [x] Chaves Primárias (PRIMARY KEY)
- [x] Chaves Estrangeiras (FOREIGN KEY)
- [x] Restrições de Unicidade (UNIQUE)
- [x] Valores Padrão (DEFAULT)
- [x] Validações (CHECK constraints)
- [x] Enums para campos categóricos

### ✅ DML (Data Manipulation Language)

- [x] INSERT: 7 funcionários, 4 máquinas, 6 produtos, 10 ordens
- [x] UPDATE: Exemplos de atualização de dados
- [x] DELETE: Exemplo comentado (evitar em produção)
- [x] SELECT: 15+ consultas avançadas

### ✅ Consultas Avançadas

- [x] **INNER JOIN**: Relacionamento entre todas as tabelas
- [x] **LEFT JOIN**: Produtos sem ordens de produção
- [x] **GROUP BY**: Agregações por categoria, responsável, etc.
- [x] **HAVING**: Filtros em agregações
- [x] **Funções de Texto**: CONCAT, UPPER, LIKE, SUBSTRING
- [x] **Funções de Data**: DATEDIFF, TIMESTAMPDIFF, DATE_FORMAT
- [x] **Funções de Agregação**: COUNT, SUM, AVG, MAX, MIN
- [x] **Subconsultas**: WHERE com EXISTS, NOT EXISTS
- [x] **CASE WHEN**: Lógica condicional

### ✅ VIEW

**`vw_painel_producao`** - Painel gerencial consolidado

Combina dados de todas as tabelas para fornecer uma visão completa da produção:
- Informações da ordem
- Detalhes do produto
- Dados da máquina
- Responsável pela ordem
- Cálculo de percentual de conclusão
- Dias em produção
- Valor total produzido

```sql
SELECT * FROM vw_painel_producao 
WHERE status_ordem = 'EM PRODUÇÃO';
```

### ✅ Stored Procedure

**`sp_registrar_nova_ordem_producao`**

Automatiza o registro de novas ordens de produção com:
- Validação de produto, funcionário e máquina
- Geração automática de número da ordem (OP-AAAA-XXX)
- Status inicial como "EM PRODUÇÃO"
- Data de início automática (dia atual)
- Mensagens de retorno

**Exemplo de uso:**
```sql
CALL sp_registrar_nova_ordem_producao(1, 1, 2, 750, @numero, @msg);
SELECT @numero AS 'Número da Ordem', @msg AS 'Mensagem';
```

### ✅ Trigger

**`trg_atualizar_status_ordem_finalizada`**

Atualiza automaticamente o status da ordem para "FINALIZADA" quando a data de conclusão é preenchida pela primeira vez.

**Comportamento:**
```sql
-- Ao atualizar a data de conclusão...
UPDATE ordens_producao 
SET data_conclusao = CURDATE()
WHERE numero_ordem = 'OP-2024-005';

-- O trigger automaticamente muda status_ordem para 'FINALIZADA'
```

---

## 📊 Consultas Disponíveis

### 1. Listagem Completa de Ordens de Produção
```sql
SELECT 
    op.numero_ordem, p.nome_comercial, m.nome_maquina,
    f.nome_completo, op.data_inicio, op.status_ordem
FROM ordens_producao op
INNER JOIN produtos p ON op.id_produto = p.id_produto
INNER JOIN maquinas m ON op.id_maquina = m.id_maquina
INNER JOIN funcionarios f ON op.id_funcionario_autorizador = f.id_funcionario;
```

### 2. Funcionários Inativos
```sql
SELECT nome_completo, cpf, area_atuacao, data_admissao
FROM funcionarios
WHERE situacao = 'INATIVO';
```

### 3. Produtos por Responsável Técnico
```sql
SELECT 
    f.nome_completo,
    COUNT(p.id_produto) AS total_produtos,
    AVG(p.custo_producao) AS custo_medio
FROM funcionarios f
INNER JOIN produtos p ON f.id_funcionario = p.id_responsavel_tecnico
GROUP BY f.id_funcionario;
```

### 4. Produtos com Nome Começando em 'S'
```sql
SELECT codigo_interno, nome_comercial, categoria, custo_producao
FROM produtos
WHERE nome_comercial LIKE 'S%';
```

### 5. Idade dos Produtos no Catálogo
```sql
SELECT 
    codigo_interno,
    nome_comercial,
    data_cadastro,
    TIMESTAMPDIFF(YEAR, data_cadastro, CURDATE()) AS anos_no_catalogo,
    TIMESTAMPDIFF(MONTH, data_cadastro, CURDATE()) AS meses_no_catalogo
FROM produtos;
```

### 6. Eficiência das Máquinas
```sql
SELECT 
    m.nome_maquina,
    COUNT(op.id_ordem) AS total_ordens,
    SUM(op.quantidade_produzida) AS total_produzido,
    m.capacidade_diaria
FROM maquinas m
LEFT JOIN ordens_producao op ON m.id_maquina = op.id_maquina
GROUP BY m.id_maquina;
```

### 7. Ordens em Produção com Progresso
```sql
SELECT 
    numero_ordem,
    DATEDIFF(CURDATE(), data_inicio) AS dias_em_producao,
    quantidade_planejada,
    quantidade_produzida,
    ROUND((quantidade_produzida / quantidade_planejada) * 100, 2) AS percentual
FROM ordens_producao
WHERE status_ordem = 'EM PRODUÇÃO';
```

### 8. Análise por Categoria de Produto
```sql
SELECT 
    categoria,
    COUNT(id_produto) AS tipos_produtos,
    AVG(custo_producao) AS custo_medio,
    MAX(custo_producao) AS custo_maximo
FROM produtos
GROUP BY categoria;
```

### 9. Relatório Mensal de Produção
```sql
SELECT 
    DATE_FORMAT(data_inicio, '%Y-%m') AS mes,
    COUNT(*) AS total_ordens,
    SUM(quantidade_produzida) AS total_produzido
FROM ordens_producao
GROUP BY DATE_FORMAT(data_inicio, '%Y-%m')
ORDER BY mes DESC;
```

### 10. Produtos Nunca Produzidos
```sql
SELECT 
    p.codigo_interno,
    p.nome_comercial,
    f.nome_completo AS responsavel
FROM produtos p
LEFT JOIN ordens_producao op ON p.id_produto = op.id_produto
INNER JOIN funcionarios f ON p.id_responsavel_tecnico = f.id_funcionario
WHERE op.id_ordem IS NULL;
```

---

## 💡 Exemplos de Uso

### Cenário 1: Registrar Nova Ordem de Produção

```sql
-- Método 1: Usando a Stored Procedure (Recomendado)
CALL sp_registrar_nova_ordem_producao(3, 1, 2, 1500, @num, @msg);
SELECT @num, @msg;

-- Método 2: INSERT manual
INSERT INTO ordens_producao 
(numero_ordem, id_produto, id_maquina, id_funcionario_autorizador, 
 data_inicio, quantidade_planejada, status_ordem)
VALUES 
('OP-2024-011', 3, 2, 1, CURDATE(), 1500, 'EM PRODUÇÃO');
```

### Cenário 2: Finalizar Ordem de Produção

```sql
-- Atualizar data de conclusão (trigger ativa automaticamente)
UPDATE ordens_producao 
SET data_conclusao = CURDATE(),
    quantidade_produzida = 1450
WHERE numero_ordem = 'OP-2024-011';

-- Verificar se status foi atualizado para FINALIZADA
SELECT numero_ordem, status_ordem, data_conclusao 
FROM ordens_producao 
WHERE numero_ordem = 'OP-2024-011';
```

### Cenário 3: Consultar Dashboard de Produção

```sql
-- Usando a VIEW criada
SELECT 
    numero_ordem,
    nome_produto,
    nome_maquina,
    funcionario_responsavel,
    percentual_conclusao,
    dias_producao,
    status_ordem
FROM vw_painel_producao
WHERE status_ordem IN ('EM PRODUÇÃO', 'PAUSADA')
ORDER BY dias_producao DESC;
```

### Cenário 4: Adicionar Novo Produto

```sql
INSERT INTO produtos 
(codigo_interno, nome_comercial, descricao, id_responsavel_tecnico, 
 custo_producao, categoria)
VALUES 
('PROD-MOD-007', 'Módulo Bluetooth 5.0 TechConnect', 
 'Módulo de comunicação Bluetooth de baixo consumo', 
 6, 42.30, 'MÓDULO');
```

### Cenário 5: Inativar Funcionário

```sql
UPDATE funcionarios 
SET situacao = 'INATIVO'
WHERE id_funcionario = 7;

-- Verificar funcionários ativos
SELECT nome_completo, area_atuacao, situacao 
FROM funcionarios 
WHERE situacao = 'ATIVO';
```

---

## 📈 Relatórios Gerenciais

### KPIs Principais

```sql
-- Total de Ordens por Status
SELECT status_ordem, COUNT(*) AS total
FROM ordens_producao
GROUP BY status_ordem;

-- Eficiência Geral de Produção
SELECT 
    SUM(quantidade_planejada) AS total_planejado,
    SUM(quantidade_produzida) AS total_produzido,
    ROUND((SUM(quantidade_produzida) / SUM(quantidade_planejada)) * 100, 2) AS eficiencia_percentual
FROM ordens_producao;

-- Custo Total de Produção por Categoria
SELECT 
    p.categoria,
    SUM(op.quantidade_produzida * p.custo_producao) AS custo_total
FROM produtos p
INNER JOIN ordens_producao op ON p.id_produto = op.id_produto
GROUP BY p.categoria
ORDER BY custo_total DESC;
```

---

## 🔧 Manutenção e Boas Práticas

### Backup do Banco

```bash
mysqldump -u root -p techmarica_db > backup_techmarica_$(date +%Y%m%d).sql
```

### Restauração

```bash
mysql -u root -p techmarica_db < backup_techmarica_20241123.sql
```

### Otimização

```sql
-- Analisar tabelas
ANALYZE TABLE funcionarios, maquinas, produtos, ordens_producao;

-- Otimizar tabelas
OPTIMIZE TABLE ordens_producao;
```

---

## 📝 Conceitos Aplicados

### ✓ Normalização
- **1NF**: Valores atômicos em todas as colunas
- **2NF**: Eliminação de dependências parciais
- **3NF**: Eliminação de dependências transitivas

### ✓ Integridade Referencial
- Uso de FOREIGN KEY com CASCADE
- Validações com CHECK constraints
- UNIQUE para evitar duplicatas

### ✓ Segurança
- Separação de responsabilidades
- Validações em Stored Procedures
- Controle de acesso por área

---

## 🎓 Conteúdos Demonstrados

| Tópico | Implementado | Arquivo |
|--------|--------------|---------|
| CREATE TABLE | ✅ | Linhas 11-70 |
| ALTER TABLE | ✅ | Implícito nas FKs |
| PRIMARY KEY | ✅ | Todas as tabelas |
| FOREIGN KEY | ✅ | produtos, ordens_producao |
| UNIQUE | ✅ | cpf, codigo_maquina, etc |
| DEFAULT | ✅ | situacao, status_ordem |
| CHECK | ✅ | custo_producao, quantidade |
| INSERT | ✅ | Linhas 76-138 |
| UPDATE | ✅ | Linhas 326-339 |
| DELETE | ✅ | Linha 342 (comentado) |
| SELECT | ✅ | 15+ consultas |
| INNER JOIN | ✅ | Consulta 1, 3, 6, etc |
| LEFT JOIN | ✅ | Consulta 6, produtos sem ordens |
| Funções de Texto | ✅ | CONCAT, LIKE, UPPER |
| Funções de Data | ✅ | DATEDIFF, TIMESTAMPDIFF |
| Funções de Agregação | ✅ | COUNT, SUM, AVG, MAX, MIN |
| GROUP BY | ✅ | Todas as agregações |
| HAVING | ✅ | Consulta 6 |
| ORDER BY | ✅ | Todas as consultas |
| VIEW | ✅ | vw_painel_producao |
| Stored Procedure | ✅ | sp_registrar_nova_ordem |
| Trigger | ✅ | trg_atualizar_status |

---

## 👨‍💻 Autor

Pedro Rangel Silva

Projeto acadêmico de Banco de Dados - 2025

---

## 📄 Licença

Este projeto é de uso educacional e foi desenvolvido como trabalho acadêmico.

---

## 🙏 Agradecimentos

- Professor Fabricio da disciplina de Banco de Dados
- Documentação oficial do MySQL

---

