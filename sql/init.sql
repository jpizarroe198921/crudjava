-- Crear base de datos si no existe
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'crud_db')
BEGIN
    CREATE DATABASE crud_db;
END
GO

USE crud_db;
GO

-- Crear tabla products
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'products')
BEGIN
    CREATE TABLE products (
        id          BIGINT IDENTITY(1,1) PRIMARY KEY,
        name        NVARCHAR(150)   NOT NULL,
        description NVARCHAR(500)   NULL,
        price       DECIMAL(12,2)   NOT NULL,
        stock       INT             NOT NULL DEFAULT 0,
        category    NVARCHAR(100)   NOT NULL,
        active      BIT             NOT NULL DEFAULT 1,
        created_at  DATETIME2       NOT NULL DEFAULT GETDATE(),
        updated_at  DATETIME2       NULL
    );

    -- Indice por categoria
    CREATE INDEX IX_products_category ON products (category);

    -- Indice por estado activo
    CREATE INDEX IX_products_active ON products (active);
END
GO

-- Datos de ejemplo
IF NOT EXISTS (SELECT TOP 1 1 FROM products)
BEGIN
    INSERT INTO products (name, description, price, stock, category, active, created_at)
    VALUES
        ('Laptop HP Pavilion',      'Laptop 15.6" Intel Core i7 16GB RAM 512GB SSD',  2599990.00, 25,  'Tecnologia',      1, GETDATE()),
        ('Mouse Logitech MX Master', 'Mouse ergonomico inalambrico',                    189990.00,  50,  'Accesorios',      1, GETDATE()),
        ('Monitor Samsung 27"',      'Monitor IPS 4K 60Hz USB-C',                       899990.00,  15,  'Tecnologia',      1, GETDATE()),
        ('Teclado Mecanico Keychron', 'Teclado mecanico RGB switches brown',            149990.00,  30,  'Accesorios',      1, GETDATE()),
        ('Silla Ergonomica',          'Silla de oficina ajustable con soporte lumbar',  459990.00,  10,  'Mobiliario',      1, GETDATE());
END
GO
