# 🎯 PROPUESTA: BASE DE DATOS WEB OPTIMIZADA

## 📊 ANÁLISIS DE LA ESTRUCTURA ACTUAL DEL ERP

### ✅ FORTALEZAS IDENTIFICADAS
- Normalización correcta y eliminación de redundancia
- Sistema multi-sucursal bien implementado
- Flexibilidad con metadatos extensibles (`ARTICULOSDATOSADICIONALES`)
- Control de stock granular por sucursal

### ⚠️ PROBLEMAS IDENTIFICADOS

#### 1. RENDIMIENTO
- **Query principal requiere 7+ JOINs** para mostrar un producto
- Consultas pesadas para cargar catálogo completo
- No optimizada para consultas web frecuentes

#### 2. CAMPOS FALTANTES PARA E-COMMERCE
- ❌ Sin sistema de imágenes de productos
- ❌ Sin campos SEO (meta title, description, URLs amigables)
- ❌ Sin categorización específica para web
- ❌ Sin atributos variables (color, talla, etc.)
- ❌ Sin sistema de productos relacionados/recomendados

#### 3. LIMITACIONES DE STOCK
- ❌ Sin manejo de stock reservado durante checkout
- ❌ Sin historial de movimientos de stock
- ❌ Sin alertas de stock bajo

#### 4. SISTEMA DE PRECIOS RÍGIDO
- ❌ Sin precios por cantidad/volumen
- ❌ Sin precios preferenciales por cliente
- ❌ Sin sistema de cupones de descuento

---

## 🚀 PROPUESTA: ESTRUCTURA BD WEB OPTIMIZADA

### OPCIÓN RECOMENDADA: ESTRUCTURA DESNORMALIZADA

```sql
-- =====================================================
-- TABLA PRINCIPAL DE PRODUCTOS WEB (OPTIMIZADA)
-- =====================================================
CREATE TABLE productos_web (
    id SERIAL PRIMARY KEY,
    codigo_erp INT UNIQUE NOT NULL,           -- FK al código del ERP
    ean VARCHAR(50),
    
    -- Información básica
    nombre VARCHAR(255) NOT NULL,
    descripcion_corta VARCHAR(500),
    descripcion_larga TEXT,
    slug VARCHAR(255) UNIQUE NOT NULL,        -- URL amigable: /productos/leche-la-serenisima-1l
    
    -- Precios optimizados (precalculados)
    precio_base DECIMAL(10,2) NOT NULL,
    precio_actual DECIMAL(10,2) NOT NULL,     -- Precio con ofertas aplicadas
    precio_oferta DECIMAL(10,2),
    descuento_porcentaje DECIMAL(5,2),
    fecha_oferta_inicio DATE,
    fecha_oferta_fin DATE,
    
    -- Stock optimizado
    stock_disponible INT DEFAULT 0,
    stock_reservado INT DEFAULT 0,            -- Para carritos activos
    stock_minimo INT DEFAULT 5,               -- Alerta stock bajo
    permite_venta_sin_stock BOOLEAN DEFAULT false,
    
    -- Categorización web específica
    categoria_principal VARCHAR(100),          -- Ej: "Lácteos"
    categoria_secundaria VARCHAR(100),         -- Ej: "Leches"
    categoria_terciaria VARCHAR(100),          -- Ej: "Leche Entera"
    tags TEXT[],                              -- ["sin lactosa", "orgánica", "descremada"]
    
    -- Datos físicos del producto
    peso_gramos INT,
    unidad_medida VARCHAR(20),                -- "gr", "ml", "un", "kg"
    cantidad_presentacion INT,
    unidades_por_bulto DECIMAL(8,2),
    
    -- Imágenes y multimedia
    imagen_principal VARCHAR(255),            -- URL imagen principal
    imagenes_adicionales TEXT[],              -- Array de URLs adicionales
    video_url VARCHAR(255),                   -- URL video del producto (opcional)
    
    -- Estado y visibilidad
    activo BOOLEAN DEFAULT true,
    visible_web BOOLEAN DEFAULT true,
    destacado BOOLEAN DEFAULT false,          -- Para productos destacados en home
    nuevo BOOLEAN DEFAULT false,              -- Productos nuevos (últimos 30 días)
    
    -- SEO y marketing
    meta_title VARCHAR(60),                   -- Título para SEO
    meta_description VARCHAR(160),            -- Descripción para SEO
    keywords TEXT[],                          -- Palabras clave para búsqueda
    
    -- Métricas y analytics
    vistas INT DEFAULT 0,                     -- Contador de visualizaciones
    ventas_totales INT DEFAULT 0,             -- Total vendido (histórico)
    rating_promedio DECIMAL(3,2) DEFAULT 0,   -- Promedio de calificaciones
    total_reviews INT DEFAULT 0,              -- Total de reseñas
    
    -- Datos del ERP (sincronizados)
    departamento_erp INT,
    familia_erp INT,
    subfamilia_erp INT,
    marca_erp INT,
    proveedor_erp INT,
    
    -- Control de sincronización
    fecha_creacion TIMESTAMP DEFAULT NOW(),
    fecha_actualizacion TIMESTAMP DEFAULT NOW(),
    ultima_sincronizacion TIMESTAMP,
    hash_datos VARCHAR(32),                   -- Para detectar cambios
    
    -- Índices recomendados
    INDEX idx_activo_visible (activo, visible_web),
    INDEX idx_categoria (categoria_principal, categoria_secundaria),
    INDEX idx_precio (precio_actual),
    INDEX idx_stock (stock_disponible),
    INDEX idx_slug (slug),
    INDEX idx_codigo_erp (codigo_erp),
    INDEX idx_tags USING GIN (tags),
    INDEX idx_search (nombre, descripcion_corta) -- Para búsqueda full-text
);

-- =====================================================
-- ATRIBUTOS VARIABLES POR PRODUCTO
-- =====================================================
CREATE TABLE producto_atributos (
    id SERIAL PRIMARY KEY,
    producto_id INT REFERENCES productos_web(id) ON DELETE CASCADE,
    nombre VARCHAR(50) NOT NULL,              -- "color", "talla", "sabor"
    valor VARCHAR(100) NOT NULL,              -- "rojo", "L", "chocolate"
    orden INT DEFAULT 0,                      -- Para ordenar atributos
    visible_filtro BOOLEAN DEFAULT true,     -- Si aparece en filtros de búsqueda
    
    UNIQUE(producto_id, nombre, valor)
);

-- =====================================================
-- CATEGORÍAS OPTIMIZADAS PARA WEB
-- =====================================================
CREATE TABLE categorias_web (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    slug VARCHAR(100) UNIQUE NOT NULL,
    descripcion TEXT,
    imagen VARCHAR(255),
    padre_id INT REFERENCES categorias_web(id),
    orden INT DEFAULT 0,
    activa BOOLEAN DEFAULT true,
    meta_title VARCHAR(60),
    meta_description VARCHAR(160),
    
    INDEX idx_padre (padre_id),
    INDEX idx_slug (slug)
);

-- =====================================================
-- PRODUCTOS RELACIONADOS Y RECOMENDACIONES
-- =====================================================
CREATE TABLE productos_relacionados (
    id SERIAL PRIMARY KEY,
    producto_id INT REFERENCES productos_web(id) ON DELETE CASCADE,
    producto_relacionado_id INT REFERENCES productos_web(id) ON DELETE CASCADE,
    tipo_relacion VARCHAR(20) DEFAULT 'relacionado', -- "relacionado", "complementario", "alternativo"
    orden INT DEFAULT 0,
    
    UNIQUE(producto_id, producto_relacionado_id)
);

-- =====================================================
-- SISTEMA DE RESEÑAS Y CALIFICACIONES
-- =====================================================
CREATE TABLE producto_reviews (
    id SERIAL PRIMARY KEY,
    producto_id INT REFERENCES productos_web(id) ON DELETE CASCADE,
    cliente_id INT,                           -- Referencia a tabla de clientes
    nombre_cliente VARCHAR(100),
    email_cliente VARCHAR(100),
    rating INT CHECK (rating >= 1 AND rating <= 5),
    titulo VARCHAR(255),
    comentario TEXT,
    verificado BOOLEAN DEFAULT false,         -- Si el cliente compró el producto
    aprobado BOOLEAN DEFAULT false,           -- Moderación de comentarios
    fecha_creacion TIMESTAMP DEFAULT NOW(),
    
    INDEX idx_producto_aprobado (producto_id, aprobado),
    INDEX idx_rating (rating)
);

-- =====================================================
-- HISTORIAL DE PRECIOS (PARA ANALYTICS)
-- =====================================================
CREATE TABLE precio_historial (
    id SERIAL PRIMARY KEY,
    producto_id INT REFERENCES productos_web(id) ON DELETE CASCADE,
    precio_anterior DECIMAL(10,2),
    precio_nuevo DECIMAL(10,2),
    motivo VARCHAR(50),                       -- "sincronizacion", "oferta", "manual"
    fecha_cambio TIMESTAMP DEFAULT NOW(),
    
    INDEX idx_producto_fecha (producto_id, fecha_cambio)
);

-- =====================================================
-- CONFIGURACIÓN DE SINCRONIZACIÓN
-- =====================================================
CREATE TABLE sync_config (
    id SERIAL PRIMARY KEY,
    nombre_config VARCHAR(50) UNIQUE NOT NULL,
    valor TEXT,
    descripcion VARCHAR(255),
    fecha_actualizacion TIMESTAMP DEFAULT NOW()
);

-- Configuraciones iniciales
INSERT INTO sync_config (nombre_config, valor, descripcion) VALUES
('ultima_sincronizacion', NULL, 'Timestamp de la última sincronización exitosa'),
('intervalo_sincronizacion', '6', 'Horas entre sincronizaciones automáticas'),
('timeout_conexion', '30', 'Timeout en segundos para conexión a BD ERP'),
('productos_por_lote', '100', 'Cantidad de productos a procesar por lote'),
('log_sincronizacion', 'true', 'Si debe guardar logs detallados de sincronización');

-- =====================================================
-- LOG DE SINCRONIZACIÓN
-- =====================================================
CREATE TABLE sync_log (
    id SERIAL PRIMARY KEY,
    fecha_inicio TIMESTAMP DEFAULT NOW(),
    fecha_fin TIMESTAMP,
    productos_procesados INT DEFAULT 0,
    productos_actualizados INT DEFAULT 0,
    productos_nuevos INT DEFAULT 0,
    productos_eliminados INT DEFAULT 0,
    errores TEXT,
    estado VARCHAR(20) DEFAULT 'en_proceso',  -- "exitoso", "con_errores", "fallido"
    duracion_segundos INT,
    
    INDEX idx_fecha_estado (fecha_inicio, estado)
);
```

---

## 🔄 PROCESO DE SINCRONIZACIÓN OPTIMIZADO

### ALGORITMO DE SINCRONIZACIÓN

```python
def sincronizar_productos_optimizado():
    """
    Proceso de sincronización 4 veces al día
    """
    
    # 1. EXTRAER datos del ERP (query pesada, se ejecuta solo aquí)
    query_erp = """
    SELECT 
        a.Codigo, a.EAN, a.Descripcion, a.PrecioVenta,
        a.Peso, a.PresentacionCantidad, a.PresentacionUnidad,
        d.Descripcion as Departamento,
        f.Descripcion as Familia, 
        sf.Descripcion as Subfamilia,
        m.Descripcion as Marca,
        COALESCE(ps.Venta, a.PrecioVenta) as PrecioFinal,
        COALESCE(s.Stock, 0) as Stock,
        COALESCE(of.PrecioOferta, 0) as PrecioOferta
    FROM ARTICULOS a
    LEFT JOIN DEPARTAMENTOS d ON d.Codigo = a.Departamento
    LEFT JOIN FAMILIAS f ON f.Codigo = a.Familia
    LEFT JOIN SUBFAMILIAS sf ON sf.Codigo = a.Subfamilia
    LEFT JOIN MARCAS m ON m.Codigo = a.Marca
    LEFT JOIN STOCK s ON s.Codigo = a.Codigo AND s.Sucursal = 5
    LEFT JOIN PRECIOSSUCURSALES ps ON ps.ArticuloCodigo = a.Codigo AND ps.Sucursal = 5
    LEFT JOIN (SELECT ArticuloCodigo, PrecioOferta FROM OFERTAS 
               WHERE GETDATE() BETWEEN Desde AND Hasta AND Sucursal IN (0,5)) of 
               ON of.ArticuloCodigo = a.Codigo
    WHERE a.HabilCajas <> 0 AND a.FechaAlta > '2000-01-01'
    """
    
    # 2. TRANSFORMAR para estructura web optimizada
    productos_web = []
    for prod_erp in datos_erp:
        producto_web = {
            'codigo_erp': prod_erp.codigo,
            'nombre': limpiar_nombre(prod_erp.descripcion),
            'slug': generar_slug(prod_erp.descripcion),
            'precio_base': prod_erp.precio_venta,
            'precio_actual': prod_erp.precio_oferta or prod_erp.precio_final,
            'precio_oferta': prod_erp.precio_oferta if prod_erp.precio_oferta > 0 else None,
            'stock_disponible': max(0, int(prod_erp.stock)),
            'categoria_principal': normalizar_categoria(prod_erp.departamento),
            'categoria_secundaria': normalizar_categoria(prod_erp.familia),
            'categoria_terciaria': normalizar_categoria(prod_erp.subfamilia),
            'peso_gramos': prod_erp.peso * 1000 if prod_erp.peso else None,
            'activo': prod_erp.stock > 0,
            'visible_web': prod_erp.stock > 0,
            'ultima_sincronizacion': datetime.now(),
            'hash_datos': generar_hash(prod_erp)
        }
        productos_web.append(producto_web)
    
    # 3. ACTUALIZAR BD web (operación rápida con UPSERT)
    actualizar_productos_web_lote(productos_web)
    
    # 4. LIMPIAR productos no sincronizados (eliminados del ERP)
    eliminar_productos_obsoletos()
    
    # 5. ACTUALIZAR métricas y cache
    actualizar_contadores_categoria()
    invalidar_cache_productos()
```

---

## 🎯 VENTAJAS DE ESTA ESTRUCTURA

### ✅ RENDIMIENTO
- **1 tabla principal** vs 7+ JOINs del ERP
- **Datos precalculados** (precios con ofertas, categorías)
- **Índices optimizados** para consultas web frecuentes
- **Cache eficiente** con datos listos para mostrar

### ✅ FLEXIBILIDAD WEB
- **URLs amigables** para SEO
- **Sistema de imágenes** robusto
- **Atributos variables** (color, talla, etc.)
- **Sistema de reseñas** integrado
- **Productos relacionados** automáticos

### ✅ ESCALABILIDAD
- **Independiente del ERP** - no afecta sistema crítico
- **Fácil agregar campos** sin modificar ERP
- **Prepared para AI/ML** (recomendaciones, search)
- **Analytics integrado** (vistas, ventas, ratings)

### ✅ MANTENIBILIDAD
- **Sincronización controlada** 4 veces al día
- **Logs detallados** de todos los cambios
- **Rollback fácil** si hay problemas
- **Testing independiente** del ERP

---

## 📋 PRÓXIMOS PASOS EN EL DESARROLLO

1. **Implementar estructura base** de la BD web optimizada
2. **Crear sincronizador** que transforme datos del ERP
3. **Desarrollar API REST** sobre la estructura optimizada
4. **Implementar cache** Redis para consultas frecuentes
5. **Crear sistema de búsqueda** full-text optimizado

---

## 🔧 CONFIGURACIÓN TÉCNICA RECOMENDADA

### BASE DE DATOS
- **PostgreSQL 15+** (mejor performance que SQL Server para web)
- **Extensiones**: `pg_trgm` (búsqueda), `uuid-ossp` (UUIDs)
- **Configuración**: Optimizada para lecturas (80% reads, 20% writes)

### HOSTING
- **BD**: Neon PostgreSQL (gratis hasta 10GB)
- **Backend**: Railway/Render (FastAPI)
- **Frontend**: Vercel (React/Next.js)
- **Imágenes**: Cloudinary (optimización automática)

### MONITOREO
- **Logs**: Integración con Sentry
- **Métricas**: Dashboard de sincronización
- **Alertas**: Stock bajo, errores de sync, performance

---

**💡 NOTA**: Esta estructura está diseñada para evolucionar. Podemos empezar con lo básico e ir agregando funcionalidades (reviews, recomendaciones, etc.) según las necesidades del negocio.
