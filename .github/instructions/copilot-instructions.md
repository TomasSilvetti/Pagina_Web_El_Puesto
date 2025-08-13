# GitHub Copilot Instructions - Supermercado El Puesto MVP

## Project Context
Building an e-commerce MVP to replace current WooCommerce site for Supermercado El Puesto. This MVP will demonstrate viability of custom solution that syncs with existing ERP system.

## Architecture Overview
- **Backend**: FastAPI (Python) - modular, scalable structure in `/backend/app/`
- **Frontend**: React + Vite - component-based architecture in `/frontend/src/`
- **Database**: PostgreSQL - optimized web structure (not ERP structure)
- **Hosting**: Vercel (frontend) + Railway (backend) + Neon (database) - all free tier

## Core Business Logic
MVP handles two product types:
- **Unit products**: Sold by quantity (e.g., dairy, packaged goods)
- **Weight products**: Sold by weight (e.g., meat, vegetables)

Price calculation differs:
- Unit: `price * quantity`
- Weight: `price_per_kg * weight_in_kg`

## Development Methodology
**CRITICAL**: Work step-by-step, ONE step at a time, request confirmation before proceeding to next step.

## Key Features to Implement
1. **Product catalog** with search/filters by category
2. **Shopping cart** with unit/weight product handling
3. **Checkout process** (no real payments - simulation only)
4. **Admin panel** with metrics dashboard and pending orders
5. **Real-time analytics** with interactive charts (Chart.js/Recharts)

## Data Structure
- 40 demo products: 20 by unit (10 dairy + 10 Arcor) + 20 by weight (10 meat + 10 vegetables)
- Real product data extracted from ERP database via remote connection
- Metrics tracking: page views, searches, cart abandonment, device types

## File Structure Patterns
```
backend/app/
├── core/          # Configuration, settings
├── models/        # SQLAlchemy models
├── routers/       # API endpoints by feature
├── services/      # Business logic
├── middleware/    # Auth, logging, métricas
└── connectors/    # Future ERP integration points

frontend/src/
├── components/    # Reusable UI components
├── pages/         # Route-level components
├── hooks/         # Lógica reutilizable
├── services/      # API calls
├── store/         # Global state management
└── utils/         # Helper functions
```

## MVP Specific Pages
1. **Home**: Productos destacados + búsqueda + sidebar hamburguesa
2. **Catálogo**: Lista productos con filtros por categoría
3. **Detalle Producto**: Selector unidad/peso según tipo producto
4. **Carrito**: Resumen compra con cálculos dinámicos
5. **Checkout**: Formulario datos cliente (sin pago real)
6. **Panel Admin**: Métricas + gráficos + pedidos pendientes

## MVP Metrics Dashboard
- **Productos más visitados** (top 10) - Gráfico barras
- **Búsquedas más frecuentes** - Lista ranking
- **Tiempo promedio en web** - Métrica simple
- **Dispositivos usados** - Gráfico torta (mobile vs desktop)
- **Visitas por día** - Gráfico líneas
- **Horarios mayor actividad** - Heatmap

## Technical Constraints
- **Mobile-first**: Must be fully responsive
- **Performance**: Load time < 2 seconds to impress stakeholders
- **Future-ready**: Code must be modular for post-MVP expansion
- **No ERP connection**: MVP uses static data, real sync comes later

## Timeline: 2 Week Sprint
- **Week 1**: Backend + estructura + BD + API + auth + métricas
- **Week 2**: Frontend + responsive + panel admin + deploy + testing

## Demo Requirements
- Show mobile experience on stakeholders' phones
- Demonstrate complete purchase flow (unit + weight products)
- Present real-time metrics dashboard
- Professional admin panel with order management

## Code Quality Standards
- FastAPI with Pydantic models for validation
- React components with proper TypeScript types
- Responsive design with Tailwind CSS
- Error handling for all API calls
- Loading states for better UX

## Deployment Strategy
All services deploy to free tiers:
- Frontend: Vercel (auto-deploy from git)
- Backend: Railway (container-based)
- Database: Neon PostgreSQL
- Images: Cloudinary (optimization)

## MVP Limitations
- **Sin pagos online**: Solo simulación checkout
- **Sin conexión ERP real**: Datos estáticos para demo
- **Sin usuarios reales**: Solo ejemplos para demostración
- **Foco**: Impresionar con UX y funcionalidad básica

When implementing features, prioritize stakeholder impression over complex functionality. This MVP is a sales tool first, production system second.
