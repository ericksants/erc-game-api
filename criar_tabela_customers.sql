-- Script SQL para criar/verificar a tabela customers no SQL Server
-- Execute este script no seu banco de dados SQL Server

-- Verificar se a tabela existe
IF OBJECT_ID('customers', 'U') IS NULL
BEGIN
    PRINT 'Criando tabela customers...'

    CREATE TABLE customers (
        id BIGINT IDENTITY(1,1) PRIMARY KEY,
        name NVARCHAR(255) NOT NULL,
        email NVARCHAR(255) NOT NULL
    )

    PRINT 'Tabela customers criada com sucesso!'
END
ELSE
BEGIN
    PRINT 'Tabela customers já existe.'

    -- Verificar estrutura da tabela
    PRINT ''
    PRINT 'Estrutura da tabela customers:'
    EXEC sp_columns 'customers'

    -- Verificar se coluna 'id' existe
    IF NOT EXISTS (
        SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_NAME = 'customers' AND COLUMN_NAME = 'id'
    )
    BEGIN
        PRINT ''
        PRINT 'AVISO: Coluna id não encontrada!'
        PRINT 'Recriando tabela com estrutura correta...'

        -- Backup dos dados se existirem
        IF EXISTS (
            SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
            WHERE TABLE_NAME = 'customers' AND COLUMN_NAME = 'name'
        )
        BEGIN
            SELECT * INTO customers_backup FROM customers
            PRINT 'Backup dos dados realizado em: customers_backup'
        END

        -- Recriar tabela
        DROP TABLE customers

        CREATE TABLE customers (
            id BIGINT IDENTITY(1,1) PRIMARY KEY,
            name NVARCHAR(255),
            email NVARCHAR(255)
        )

        PRINT 'Tabela recriada com sucesso!'
    END
END

-- Inserir dados de exemplo para teste
IF NOT EXISTS (SELECT 1 FROM customers)
BEGIN
    PRINT ''
    PRINT 'Inserindo dados de exemplo...'

    INSERT INTO customers (name, email) VALUES
    ('João Silva', 'joao@example.com'),
    ('Maria Santos', 'maria@example.com'),
    ('Pedro Oliveira', 'pedro@example.com')

    PRINT 'Dados de exemplo inseridos com sucesso!'
END

-- Verificar dados finais
PRINT ''
PRINT 'Dados na tabela customers:'
SELECT * FROM customers

