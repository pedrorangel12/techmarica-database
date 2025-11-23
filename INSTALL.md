# ⚡ Instalação Rápida - TechMaricá Database

## 🚀 Início Rápido (5 minutos)

### Pré-requisitos

- MySQL 8.0+ instalado
- Acesso root ou usuário com privilégios CREATE DATABASE

### Instalação em 3 Passos

#### 1️⃣ Clone o Repositório

```bash
git clone https://github.com/pedrorangel12/techmarica-database.git
cd techmarica-database
```

#### 2️⃣ Execute o Script Principal

```bash
mysql -u root -p < techmarica_database.sql
```

**Ou via MySQL Workbench:**
1. Abra o MySQL Workbench
2. File → Open SQL Script
3. Selecione `techmarica_database.sql`
4. Execute (⚡ ícone de raio ou Ctrl+Shift+Enter)

#### 3️⃣ Verifique a Instalação

```bash
mysql -u root -p techmarica_db -e "SHOW TABLES;"
```

**Saída esperada:**
```
+-------------------------+
| Tables_in_techmarica_db |
+-------------------------+
| funcionarios            |
| maquinas                |
| ordens_producao         |
| produtos                |
+-------------------------+
```

---

## ✅ Teste Rápido

Execute os testes para garantir que tudo está funcionando:

```bash
mysql -u root -p techmarica_db < testes_completos.sql
```

---

## 🎯 Primeiros Comandos

### Conectar ao Banco

```bash
mysql -u root -p techmarica_db
```

### Visualizar Dados

```sql
-- Ver todos os produtos
SELECT * FROM produtos;

-- Ver ordens em produção
SELECT * FROM vw_painel_producao WHERE status_ordem = 'EM PRODUÇÃO';

-- Contar registros
SELECT COUNT(*) FROM ordens_producao;
```

### Criar Nova Ordem de Produção

```sql
CALL sp_registrar_nova_ordem_producao(1, 1, 2, 500, @num, @msg);
SELECT @num AS Ordem, @msg AS Mensagem;
```

---

## 🔧 Troubleshooting

### Problema: "Access denied for user"

**Solução:**
```bash
# Verifique suas credenciais
mysql -u root -p

# Ou crie um novo usuário
CREATE USER 'techmarica'@'localhost' IDENTIFIED BY 'senha_forte';
GRANT ALL PRIVILEGES ON techmarica_db.* TO 'techmarica'@'localhost';
FLUSH PRIVILEGES;
```

### Problema: "Database already exists"

**Solução 1: Remover banco existente**
```sql
DROP DATABASE IF EXISTS techmarica_db;
```

**Solução 2: Fazer backup primeiro**
```bash
mysqldump -u root -p techmarica_db > backup_$(date +%Y%m%d).sql
DROP DATABASE techmarica_db;
```

### Problema: "Table doesn't exist"

**Solução:**
```bash
# Re-execute o script principal
mysql -u root -p < techmarica_database.sql
```

---

## 📦 Estrutura dos Arquivos

```
techmarica-database/
│
├── techmarica_database.sql    # Script principal (execute primeiro)
├── testes_completos.sql       # Testes e validações
├── README.md                  # Documentação completa
├── INSTALL.md                 # Este arquivo
├── CONTRIBUTING.md            # Guia de contribuição
└── .gitignore                # Arquivos ignorados pelo Git
```

---

## 🎓 Próximos Passos

1. **Explore os dados**: `SELECT * FROM vw_painel_producao;`
2. **Leia a documentação**: Veja o [README.md](README.md)
3. **Execute os testes**: `mysql -u root -p techmarica_db < testes_completos.sql`
4. **Crie suas próprias consultas**
5. **Contribua**: Veja [CONTRIBUTING.md](CONTRIBUTING.md)

---

## 📞 Suporte

- **Issues**: Reporte problemas em [GitHub Issues]
- **Documentação**: Consulte o [README.md](README.md) completo
- **Exemplos**: Veja [testes_completos.sql](testes_completos.sql)

---

## ⚙️ Configuração Avançada

### Otimização de Performance

```sql
-- Analisar tabelas
ANALYZE TABLE funcionarios, maquinas, produtos, ordens_producao;

-- Adicionar índices personalizados (opcional)
CREATE INDEX idx_produto_categoria ON produtos(categoria);
CREATE INDEX idx_ordem_status ON ordens_producao(status_ordem);
CREATE INDEX idx_func_situacao ON funcionarios(situacao);
```

### Criar Usuário Específico

```sql
-- Criar usuário com permissões limitadas
CREATE USER 'app_techmarica'@'localhost' IDENTIFIED BY 'senha_app_forte';

-- Conceder apenas SELECT, INSERT, UPDATE
GRANT SELECT, INSERT, UPDATE ON techmarica_db.* TO 'app_techmarica'@'localhost';

-- Permitir execução de procedures
GRANT EXECUTE ON techmarica_db.* TO 'app_techmarica'@'localhost';

FLUSH PRIVILEGES;
```

### Backup Automatizado

```bash
#!/bin/bash
# Salve como backup_techmarica.sh

DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="/path/to/backups"
DB_NAME="techmarica_db"

mysqldump -u root -p${MYSQL_PASSWORD} ${DB_NAME} > ${BACKUP_DIR}/backup_${DATE}.sql

# Manter apenas últimos 7 dias
find ${BACKUP_DIR} -name "backup_*.sql" -mtime +7 -delete
```

---

