-- DIAGRAMA ENTIDAD-RELACIÓN: BASE DE DATOS SUPERMERCADO EL PUESTO
-- Formato: DDL SQL para fácil comprensión por IA

-- =====================================================
-- ENTIDADES PRINCIPALES DE PRODUCTOS
-- =====================================================

-- Tabla central de productos
CREATE TABLE ARTICULOS (
    Codigo INT PRIMARY KEY,                    -- Código interno único
    EAN VARCHAR(50),                          -- Código de barras
    Descripcion VARCHAR(255) NOT NULL,        -- Nombre del producto
    PrecioVenta DECIMAL(10,2),               -- Precio base
    Tipo CHAR(1) DEFAULT 'N',                -- Tipo de artículo
    Departamento INT,                         -- FK a DEPARTAMENTOS (rubro)
    Familia INT,                             -- FK a FAMILIAS
    Subfamilia INT,                          -- FK a SUBFAMILIAS
    Marca INT,                               -- FK a MARCAS
    Proveedor INT,                           -- FK a PROVEEDORES
    UxB DECIMAL(8,2) DEFAULT 0,             -- Unidades por bulto
    Peso DECIMAL(8,2) DEFAULT 0,            -- Peso del producto
    PresentacionCantidad INT,                -- Cantidad en presentación
    PresentacionUnidad VARCHAR(10),          -- Unidad (gr, ml, un, etc.)
    DescuentoXCaja DECIMAL(5,2) DEFAULT 0,   -- Descuento por caja
    HabilCajas INT NOT NULL,                 -- Habilitado para cajas (debe ser <> 0)
    FechaAlta DATETIME,                      -- Fecha de alta del producto
    
    -- Constraints
    CONSTRAINT FK_Articulos_Departamento FOREIGN KEY (Departamento) REFERENCES DEPARTAMENTOS(Codigo),
    CONSTRAINT FK_Articulos_Familia FOREIGN KEY (Familia) REFERENCES FAMILIAS(Codigo),
    CONSTRAINT FK_Articulos_Subfamilia FOREIGN KEY (Subfamilia) REFERENCES SUBFAMILIAS(Codigo),
    CONSTRAINT FK_Articulos_Marca FOREIGN KEY (Marca) REFERENCES MARCAS(Codigo),
    CONSTRAINT FK_Articulos_Proveedor FOREIGN KEY (Proveedor) REFERENCES PROVEEDORES(Codigo)
);

-- =====================================================
-- TABLAS DE CLASIFICACIÓN Y CATÁLOGO
-- =====================================================

-- Rubros principales (Lácteos, Bebidas, etc.)
CREATE TABLE DEPARTAMENTOS (
    Codigo INT PRIMARY KEY,
    Descripcion VARCHAR(100) NOT NULL
);

-- Familias de productos
CREATE TABLE FAMILIAS (
    Codigo INT PRIMARY KEY,
    Descripcion VARCHAR(100) NOT NULL
);

-- Subfamilias (categorías más específicas)
CREATE TABLE SUBFAMILIAS (
    Codigo INT PRIMARY KEY,
    Descripcion VARCHAR(100) NOT NULL
);

-- Marcas/fabricantes
CREATE TABLE MARCAS (
    Codigo INT PRIMARY KEY,
    Descripcion VARCHAR(100) NOT NULL
);

-- Proveedores/distribuidores
CREATE TABLE PROVEEDORES (
    Codigo INT PRIMARY KEY,
    Descripcion VARCHAR(100) NOT NULL
);

-- =====================================================
-- GESTIÓN DE STOCK E INVENTARIO
-- =====================================================

-- Stock por sucursal (CRÍTICO: Sucursal 5 para web)
CREATE TABLE STOCK (
    Codigo INT,                              -- FK a ARTICULOS
    Sucursal INT,                            -- ID sucursal (5 = web)
    Stock DECIMAL(10,3) DEFAULT 0,           -- Cantidad disponible
    UltimaActualizacion DATETIME DEFAULT GETDATE(),
    
    PRIMARY KEY (Codigo, Sucursal),
    CONSTRAINT FK_Stock_Articulo FOREIGN KEY (Codigo) REFERENCES ARTICULOS(Codigo),
    CONSTRAINT FK_Stock_Sucursal FOREIGN KEY (Sucursal) REFERENCES SUCURSALES(Codigo)
);

-- Precios específicos por sucursal
CREATE TABLE PRECIOSSUCURSALES (
    ArticuloCodigo INT,                      -- FK a ARTICULOS
    Sucursal INT,                            -- ID sucursal
    Venta DECIMAL(10,2),                     -- Precio de venta específico
    FechaModificacion DATETIME DEFAULT GETDATE(),
    
    PRIMARY KEY (ArticuloCodigo, Sucursal),
    CONSTRAINT FK_PreciosSuc_Articulo FOREIGN KEY (ArticuloCodigo) REFERENCES ARTICULOS(Codigo),
    CONSTRAINT FK_PreciosSuc_Sucursal FOREIGN KEY (Sucursal) REFERENCES SUCURSALES(Codigo)
);

-- =====================================================
-- SISTEMA DE OFERTAS Y PROMOCIONES
-- =====================================================

-- Ofertas y descuentos
CREATE TABLE OFERTAS (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    ArticuloCodigo INT NOT NULL,             -- FK a ARTICULOS
    PrecioOferta DECIMAL(10,2) NOT NULL,     -- Precio con descuento
    Desde DATE NOT NULL,                     -- Fecha inicio
    Hasta DATE NOT NULL,                     -- Fecha fin
    Sucursal INT,                            -- 0=cadena, 5=sucursal específica
    Descripcion VARCHAR(255),                -- Descripción de la oferta
    
    CONSTRAINT FK_Ofertas_Articulo FOREIGN KEY (ArticuloCodigo) REFERENCES ARTICULOS(Codigo),
    CONSTRAINT FK_Ofertas_Sucursal FOREIGN KEY (Sucursal) REFERENCES SUCURSALES(Codigo)
);

-- =====================================================
-- DATOS ADICIONALES PARA WEB
-- =====================================================

-- Metadatos adicionales para productos (CRÍTICO PARA WEB)
CREATE TABLE ARTICULOSDATOSADICIONALES (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Articulo INT NOT NULL,                   -- FK a ARTICULOS
    Campo VARCHAR(50) NOT NULL,              -- Tipo de dato
    Dato VARCHAR(500),                       -- Valor del dato
    FechaSincro DATETIME DEFAULT GETDATE(),  -- Fecha de sincronización
    
    CONSTRAINT FK_ArtDatos_Articulo FOREIGN KEY (Articulo) REFERENCES ARTICULOS(Codigo)
);

-- CAMPOS IMPORTANTES EN ARTICULOSDATOSADICIONALES:
-- 'WEBTEMP' o 'WEBTEMP_BORRAR' = Control de publicación web
-- 'WEB_MINIMO_GR' = Cantidad mínima en gramos
-- 'WEB_PASO_GR' = Paso de incremento
-- 'WEB_ALTO', 'WEB_ANCHO', 'WEB_LARGO' = Dimensiones
-- 'WEB_PRECIO_FRACCION' = Precio por fracción
-- 'WEB_CATEGORIA_ADICIONAL' = Categoría adicional
-- 'WEB_DESCRIPCION' = Descripción específica para web
-- 'WEB_ID' = ID del producto en la web

-- =====================================================
-- CONTROL DE SINCRONIZACIÓN
-- =====================================================

-- Registro de cambios para sincronización
CREATE TABLE NOVEDADES (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Articulo INT NOT NULL,                   -- FK a ARTICULOS
    Fecha DATETIME DEFAULT GETDATE(),        -- Fecha del cambio
    Sucursal INT,                            -- Sucursal afectada
    TipoMovimiento VARCHAR(20),              -- Tipo de cambio
    
    CONSTRAINT FK_Novedades_Articulo FOREIGN KEY (Articulo) REFERENCES ARTICULOS(Codigo)
);

-- =====================================================
-- GESTIÓN DE SUCURSALES
-- =====================================================

-- Sucursales de la cadena
CREATE TABLE SUCURSALES (
    Codigo INT PRIMARY KEY,
    Descripcion VARCHAR(100) NOT NULL,
    Direccion VARCHAR(255),
    TieneWeb BIT DEFAULT 0                   -- Solo sucursal 5 tiene web
);

-- =====================================================
-- E-COMMERCE: CLIENTES Y PEDIDOS
-- =====================================================

-- Clientes registrados en la web
CREATE TABLE CLIENTES (
    Codigo INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Telefono VARCHAR(20),
    Direccion VARCHAR(255),
    CUIT VARCHAR(15),
    CondicionIVA VARCHAR(30)                 -- monotributista, responsable-inscripto, exento
);

-- Pedidos realizados por web
CREATE TABLE PEDIDOS (
    Numero INT IDENTITY(1,1) PRIMARY KEY,
    Cliente INT,                             -- FK a CLIENTES
    Fecha DATETIME DEFAULT GETDATE(),
    Total DECIMAL(10,2) NOT NULL,
    Estado VARCHAR(20) DEFAULT 'pendiente',  -- pendiente, confirmado, preparando, entregado
    Sucursal INT DEFAULT 5,                  -- Siempre sucursal 5 para web
    MetodoPago VARCHAR(20),                  -- efectivo, tarjeta, transferencia
    Observaciones TEXT,
    
    CONSTRAINT FK_Pedidos_Cliente FOREIGN KEY (Cliente) REFERENCES CLIENTES(Codigo),
    CONSTRAINT FK_Pedidos_Sucursal FOREIGN KEY (Sucursal) REFERENCES SUCURSALES(Codigo)
);

-- Detalle de productos en cada pedido
CREATE TABLE PEDIDOSDETALLE (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Pedido INT NOT NULL,                     -- FK a PEDIDOS
    Articulo INT NOT NULL,                   -- FK a ARTICULOS
    Cantidad DECIMAL(8,3) NOT NULL,          -- Cantidad comprada
    PrecioUnitario DECIMAL(10,2) NOT NULL,   -- Precio al momento de la compra
    Subtotal DECIMAL(10,2) NOT NULL,         -- Cantidad * PrecioUnitario
    Descuento DECIMAL(10,2) DEFAULT 0,       -- Descuento aplicado
    
    CONSTRAINT FK_PedDet_Pedido FOREIGN KEY (Pedido) REFERENCES PEDIDOS(Numero),
    CONSTRAINT FK_PedDet_Articulo FOREIGN KEY (Articulo) REFERENCES ARTICULOS(Codigo)
);

-- Promociones aplicadas a pedidos
CREATE TABLE PROMOCIONESAPLICADAS (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Pedido INT NOT NULL,                     -- FK a PEDIDOS
    TipoPromocion VARCHAR(50),               -- Tipo de promoción
    ImporteDescuento DECIMAL(10,2),          -- Monto del descuento
    Descripcion VARCHAR(255),                -- Descripción de la promoción
    
    CONSTRAINT FK_PromoApl_Pedido FOREIGN KEY (Pedido) REFERENCES PEDIDOS(Numero)
);

-- =====================================================
-- ÍNDICES RECOMENDADOS PARA PERFORMANCE WEB
-- =====================================================

-- Productos habilitados para web
CREATE INDEX IX_Articulos_Web 
ON ARTICULOS(HabilCajas, FechaAlta) 
WHERE HabilCajas <> 0;

-- Stock de sucursal 5 con stock disponible
CREATE INDEX IX_Stock_Sucursal5 
ON STOCK(Sucursal, Codigo, Stock) 
WHERE Sucursal = 5 AND Stock > 0;

-- Ofertas vigentes
CREATE INDEX IX_Ofertas_Vigentes 
ON OFERTAS(Sucursal, Desde, Hasta, ArticuloCodigo) 
WHERE Sucursal IN (0, 5);

-- Datos web de productos
CREATE INDEX IX_ArtDatos_Web 
ON ARTICULOSDATOSADICIONALES(Articulo, Campo, Dato) 
WHERE Campo IN ('WEBTEMP', 'WEBTEMP_BORRAR', 'WEB_ID');

-- =====================================================
-- QUERY PRINCIPAL PARA PRODUCTOS WEB
-- =====================================================

-- Esta es la query principal basada en los logs del sistema:
/*
SELECT 
    a.EAN, a.Codigo, a.Descripcion, a.PrecioVenta,
    ISNULL(a.Tipo, 'N') AS Tipo,
    a.Departamento AS RubroCod, 
    a.Familia AS FamiliaCod, 
    a.Subfamilia AS SubfamiliaCod, 
    a.Marca AS MarcaCod, 
    a.Proveedor AS ProveedorCod,
    ISNULL(m.Descripcion, '') AS Marca, 
    ISNULL(f.Descripcion, '') AS Familia, 
    ISNULL(sf.Descripcion, '') AS SubFamilia, 
    ISNULL(d.Descripcion, '') AS Rubro,
    ps.Venta AS VentaSuc5,
    ISNULL(oc.PrecioOferta, 0) AS PrecioOfertaCadena, 
    ISNULL(os.PrecioOferta, 0) AS PrecioOfertaSucursal,
    s.Stock,
    a.Peso, a.PresentacionCantidad, a.PresentacionUnidad,
    a.UxB, a.DescuentoXCaja
FROM ARTICULOS a
LEFT JOIN MARCAS m ON m.Codigo = a.Marca
LEFT JOIN FAMILIAS f ON f.Codigo = a.Familia
LEFT JOIN SUBFAMILIAS sf ON sf.Codigo = a.Subfamilia
LEFT JOIN DEPARTAMENTOS d ON d.Codigo = a.Departamento
LEFT JOIN STOCK s ON s.Codigo = a.Codigo AND s.Sucursal = 5
LEFT JOIN PRECIOSSUCURSALES ps ON ps.ArticuloCodigo = a.Codigo AND ps.Sucursal = 5
LEFT JOIN (SELECT ArticuloCodigo, PrecioOferta FROM OFERTAS 
           WHERE GETDATE() BETWEEN Desde AND Hasta AND Sucursal = 0) oc 
           ON oc.ArticuloCodigo = a.Codigo
LEFT JOIN (SELECT ArticuloCodigo, PrecioOferta FROM OFERTAS 
           WHERE GETDATE() BETWEEN Desde AND Hasta AND Sucursal = 5) os 
           ON os.ArticuloCodigo = a.Codigo
LEFT JOIN ARTICULOSDATOSADICIONALES adw ON adw.Articulo = a.Codigo 
           AND adw.Campo IN ('WEBTEMP', 'WEBTEMP_BORRAR') 
           AND adw.Dato = 'SI'
WHERE a.HabilCajas <> 0 
    AND a.FechaAlta > '2000-01-01'
    AND (s.Stock > 0 OR adw.Dato = 'SI')
*/

-- =====================================================
-- RELACIONES PRINCIPALES (RESUMEN)
-- =====================================================

/*
RELACIONES CLAVE:

1. ARTICULOS es la entidad central
   - Se relaciona con todas las tablas de clasificación (1:N)
   - Tiene stock en múltiples sucursales (1:N)
   - Puede tener precios específicos por sucursal (1:N)
   - Puede tener ofertas vigentes (1:N)
   - Tiene datos adicionales para web (1:N)

2. SUCURSAL 5 es la única habilitada para web
   - Todo el stock web viene de sucursal 5
   - Los precios pueden ser específicos de sucursal 5
   - Las ofertas pueden ser generales (0) o específicas (5)

3. Sistema de pedidos web:
   - CLIENTES realizan PEDIDOS (1:N)
   - PEDIDOS contienen PEDIDOSDETALLE (1:N)
   - PEDIDOS pueden tener PROMOCIONESAPLICADAS (1:N)
   - PEDIDOSDETALLE referencia ARTICULOS (N:1)

4. Control de sincronización:
   - NOVEDADES registra cambios en productos
   - ARTICULOSDATOSADICIONALES controla visibilidad web
   - Sistema automático de sincronización cada 30-60 segundos

CAMPOS CRÍTICOS PARA WEB:
- ARTICULOS.HabilCajas <> 0 (producto activo)
- STOCK.Sucursal = 5 AND Stock > 0 (disponible en web)
- ARTICULOSDATOSADICIONALES.Campo = 'WEBTEMP' (publicado en web)
- OFERTAS con fechas vigentes (promociones activas)
*/