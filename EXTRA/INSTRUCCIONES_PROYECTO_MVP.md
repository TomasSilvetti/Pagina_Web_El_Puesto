# 📋 INSTRUCCIONES DEL PROYECTO - MVP SUPERMERCADO EL PUESTO

## 🎯 CONTEXTO DEL PROYECTO

### OBJETIVO PRINCIPAL
Crear un MVP de e-commerce para Supermercado El Puesto que reemplace la web actual (WooCommerce) y demuestre a los socios la viabilidad de una solución propia que se sincronice con el ERP existente.

### SITUACIÓN ACTUAL
- **ERP existente**: Sistema de terceros con BD SQL (estructura conocida y documentada)
- **Web actual**: WooCommerce con problemas de UX, lentitud y sincronización
- **Objetivo**: Mostrar MVP funcional que convenza a socios de continuar con desarrollo completo

---

## 🏗️ ARQUITECTURA TÉCNICA DEFINIDA

### STACK TECNOLÓGICO CONFIRMADO
- **Backend**: FastAPI (Python) - Experiencia del usuario
- **Frontend**: React + Vite - Experiencia del usuario
- **Base de Datos**: PostgreSQL - Optimizada para web
- **Hosting**: Vercel (frontend) + Railway (backend) + Neon (BD) - GRATUITO
- **Métricas**: Chart.js/Recharts para gráficos interactivos

### ESTRUCTURA ESCALABLE
```
📁 supermercado-mvp/
├── 📁 backend/                 # FastAPI modular
│   ├── app/
│   │   ├── core/              # Config escalable
│   │   ├── models/            # Modelos BD evolutivos
│   │   ├── routers/           # Endpoints por feature
│   │   ├── services/          # Lógica de negocio
│   │   ├── middleware/        # Auth, logging, métricas
│   │   └── connectors/        # Preparado para ERP futuro
│   └── requirements.txt
├── 📁 frontend/               # React escalable
│   ├── src/
│   │   ├── components/        # Componentes reutilizables
│   │   ├── pages/            # Páginas principales
│   │   ├── hooks/            # Lógica reutilizable
│   │   ├── services/         # APIs centralizadas
│   │   ├── store/            # Estado global
│   │   └── utils/            # Funciones helper
│   └── package.json
└── 📁 docs/                  # Documentación del proyecto
```

---

## 🛒 FUNCIONALIDADES DEL MVP

### PÁGINAS PRINCIPALES CONFIRMADAS
1. **🏠 Home**: Productos destacados + búsqueda + sidebar hamburguesa
2. **📋 Catálogo**: Lista productos con filtros por categoría
3. **🛒 Detalle Producto**: Selector unidad/peso según tipo producto
4. **🛍️ Carrito**: Resumen compra con cálculos dinámicos
5. **📝 Checkout**: Formulario datos cliente (sin pago real)
6. **📊 Panel Admin**: Métricas + gráficos
7. **Gestor pedidos**: muestra los pedidos pendientes y sus detalles

### CARACTERÍSTICAS TÉCNICAS REQUERIDAS
- ⚡ **Súper rápida**: Optimizada para impresionar vs web actual
- 📱 **100% responsive**: Mobile-first, demo desde celular
- 🔍 **Búsqueda instantánea**: Con filtros por categoría
- 📈 **Tracking métricas**: Tiempo real para dashboard
- 🎨 **Diseño moderno**: Colores corporativos (proporcionados después cuando estemos diseñando el frontend)

### PRODUCTOS DE EJEMPLO (40 TOTAL)
- **20 productos por unidad**: 10 lácteos + 10 productos Arcor
- **20 productos por peso**: 10 carnes + 10 verduras/frutas
- **Datos reales**: Extraídos de BD ERP vía acceso remoto

---

## 📊 SISTEMA DE MÉTRICAS CONFIRMADO

### MÉTRICAS BÁSICAS CON GRÁFICOS
- 📈 **Productos más visitados** (top 10) - Gráfico barras
- 🔍 **Búsquedas más frecuentes** - Lista ranking
- ⏱️ **Tiempo promedio en web** - Métrica simple
- 📱 **Dispositivos usados** - Gráfico torta (mobile vs desktop)
- 📊 **Visitas por día** - Gráfico líneas
- 🔥 **Horarios mayor actividad** - Heatmap

### PANEL ADMINISTRADOR
- **Acceso**: Login simple con usuario/password
- **Secciones**: 
  - Dashboard métricas con gráficos interactivos
  - Lista pedidos pendientes
  - Gestión básica productos

---

## 🕐 CRONOGRAMA DEFINIDO - 2 SEMANAS

### **SEMANA 1: BACKEND + ESTRUCTURA**
**Días 1-3: Fundación**
- Setup proyecto escalable (FastAPI + React + PostgreSQL)
- Arquitectura carpetas preparada para futuro
- BD optimizada con 40 productos reales
- API REST básica (productos, categorías)

**Días 4-7: Features Core**
- Sistema autenticación básico pero expandible
- Endpoints carrito y checkout
- Sistema métricas con tracking
- Panel admin con gráficos

### **SEMANA 2: FRONTEND + PULIDO**
**Días 8-10: Interfaz**
- Componentes React reutilizables
- Home + Catálogo + Detalle producto
- Carrito + Checkout funcional
- Responsive mobile-first

**Días 11-14: Demo Ready**
- Panel métricas con gráficos impresionantes
- Productos por unidad/peso funcionando
- Deploy en Vercel + Railway
- Testing y optimización final

---

## 🎯 METODOLOGÍA DE TRABAJO

### PRINCIPIO FUNDAMENTAL: PASO A PASO
**OBLIGATORIO**: Realizar SOLO 1 paso por vez y solicitar confirmación antes de continuar al siguiente.

### PROCESO DE CADA PASO
1. **Describir claramente** qué se va a hacer en el paso
2. **Ejecutar SOLO ese paso** sin avanzar más
3. **Mostrar resultado** del paso completado
4. **Solicitar confirmación** antes de proceder
5. **Esperar aprobación** del usuario para continuar

### COMUNICACIÓN REQUERIDA
- **Explicar** cada decisión técnica tomada
- **Justificar** elección de librerías/herramientas
- **Mostrar** código relevante creado/modificado
- **Confirmar** que funciona antes de avanzar

---

## 🔗 INTEGRACIÓN CON ERP (FUTURO)

### ACCESO DEFINIDO
- **Método**: Google Remote a computadora sucursal
- **Horarios**: 8am - 10pm disponible
- **BD ERP**: SQL (motor específico a determinar)
- **Extracción**: Guiada paso a paso vía remote

### SINCRONIZACIÓN FUTURA
- **Frecuencia**: 4 veces por día
- **Datos**: Stock, precios, productos nuevos, imágenes (sincronizacion de BD del ERP con la BD de la web)
- **Método**: Conectores modulares preparados desde MVP

---

## 🎨 DISEÑO Y UX

### REFERENCIAS
- **Colores corporativos**: Se proporcionarán durante desarrollo
- **Logo**: Disponible cuando sea necesario
- **Estilo**: Moderno, limpio, mobile-first

### UX PRIORITARIA
- **Velocidad**: Carga instantánea 
- **Facilidad uso**: Navegación intuitiva
- **Mobile**: Experiencia perfecta en celular

---

## 🚀 DEMO Y PRESENTACIÓN

### FORMATO CONFIRMADO
- **Modalidad**: Presencial desde computadora desarrollador
- **Audiencia**: Socios del supermercado
- **Acceso socios**: Opcional desde sus celulares (responsive)
- **Usuarios demo**: Cliente ejemplo + Administrador

### PUNTOS CLAVE DEMOSTRACIÓN
1. **Mostrar UX móvil** en celulares socios
2. **Demostrar compra completa** (unidad + peso)
3. **Impresionar con métricas** en tiempo real
4. **Mostrar panel admin** con pedidos y analytics

---

## ⚠️ RESTRICCIONES Y CONSIDERACIONES

### LIMITACIONES MVP
- **Sin pagos online**: Solo simulación checkout
- **Sin conexión ERP real**: Datos estáticos para demo
- **Sin usuarios reales**: Solo ejemplos para demostración
- **Foco**: Impresionar con UX y funcionalidad básica

### PREPARACIÓN PARA FUTURO
- **Código modular**: Fácil agregar features
- **BD escalable**: Preparada para sincronización
- **API extensible**: Lista para conectores ERP
- **Deploy robusto**: Migración fácil a producción

---

## ✅ CRITERIOS DE ÉXITO MVP

### TÉCNICOS
- ✅ Carga < 2 segundos
- ✅ 100% responsive mobile
- ✅ Funcionalidad carrito completa
- ✅ Métricas en tiempo real
- ✅ Deploy estable y accesible

### COMERCIALES
- ✅ Demostrar UX superior
- ✅ Mostrar potencial analytics
- ✅ Convencer viabilidad técnica
- ✅ Obtener aprobación continuar proyecto

---

## 🎯 PRÓXIMO PASO INICIAL

**PASO 1**: Crear estructura base del proyecto
- Setup repositorio con arquitectura escalable
- Configurar entorno desarrollo local
- Inicializar backend FastAPI + frontend React
- Configurar BD PostgreSQL local

**¿PROCEDER CON ESTE PRIMER PASO?**

---

*Documento actualizado: Agosto 12, 2025*
*Proyecto: MVP Supermercado El Puesto*
*Desarrollador: Tomás*
*Asistente: GitHub Copilot*
