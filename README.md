# ERP Mini — Sistema de Automatización de Inventario

Sistema web para gestión de productos, compras, ventas e inventario, con reportes y dashboard. Proyecto desarrollado como práctica de arquitectura backend en capas, base de datos relacional, API REST y despliegue con contenedores.

## Stack tecnológico

| Capa | Tecnología |
|---|---|
| Backend | Java 21 + Spring Boot 3 |
| Base de datos | PostgreSQL 16 |
| Frontend | React 18 + Vite + TypeScript |
| Contenedores | Docker + Docker Compose |
| Autenticación | JWT + Spring Security |

## Estructura del repositorio

```
erp-mini/
├── backend/          # API REST en Spring Boot
├── frontend/          # SPA en React + TypeScript
├── docker-compose.yml # Orquestación de servicios
└── README.md
```

## Módulos funcionales

- **Productos**: CRUD, categorías, control de SKU y stock mínimo
- **Proveedores**: gestión de proveedores
- **Compras**: registro de compras, incremento automático de stock
- **Ventas**: registro de ventas, validación y descuento de stock
- **Inventario**: kardex de movimientos, alertas de stock bajo
- **Reportes**: ventas por periodo, productos más vendidos, valor de inventario
- **Dashboard**: visualización de KPIs y gráficas

## Requisitos previos

- JDK 21
- Node.js LTS (22.x)
- Docker y Docker Compose
- Git

## Cómo levantar el proyecto

### 1. Clonar el repositorio

```bash
git clone git@github.com:tu-usuario/erp-mini.git
cd erp-mini
```

### 2. Levantar la base de datos

```bash
docker compose up -d
```

Esto levanta PostgreSQL 16 en el puerto `5432` con la base de datos `erp_inventario`.

### 3. Backend (en desarrollo)

> Nota: si acabas de modificar `application.yml` o algo no refleja tus cambios, corre `./mvnw clean` antes de `spring-boot:run`.

​```bash
cd backend/erp-mini-backend
./mvnw spring-boot:run
​```

### 4. Frontend (en desarrollo)

```bash
cd frontend
npm install
npm run dev
```

La aplicación quedará disponible en `http://localhost:5173`.

## Variables de entorno

Crear un archivo `.env` en la raíz (no se sube al repositorio) con:

```
POSTGRES_DB=erp_inventario
POSTGRES_USER=erp_user
POSTGRES_PASSWORD=erp_pass
JWT_SECRET=clave_secreta_temporal
```

## Estado del proyecto

🚧 En desarrollo — Fase 0 completada (setup de entorno y repositorio).

Ver el plan de desarrollo completo para el detalle de todas las fases.

## Convenciones de commits

Este proyecto sigue [Conventional Commits](https://www.conventionalcommits.org/):

```
feat: nueva funcionalidad
fix: corrección de bug
refactor: cambio de código sin alterar comportamiento
chore: mantenimiento, configuración, dependencias
docs: documentación
test: pruebas
```

## Estrategia de ramas

- `main`: rama estable
- `develop`: integración de features
- `feature/nombre-corto`: una rama por tarea (ej. `feature/crud-productos`)

## Licencia

Proyecto personal con fines de portafolio y aprendizaje.