# Hexagonal API 🎯

Una API REST implementada en Ruby on Rails 8 usando arquitectura hexagonal (puertos y adaptadores).

## Inicio Rápido

### Windows
```bash
setup.bat
```

### Linux/Mac
```bash
bash setup.sh
```

### Manual
```bash
bundle install
rails db:create
rails db:migrate
rails s
```

La API estará disponible en `http://localhost:3000`

## Requisitos

- Ruby 3.2+
- PostgreSQL 14+
- Rails 8.1

## Estructura del Proyecto

```
app/
├── domain/              # Lógica de negocio pura
│   ├── entities/       # Entidades del dominio
│   ├── exceptions/     # Excepciones personalizadas
│   └── value_objects/  # Objetos de valor
├── ports/              # Interfazes/contratos
├── application/        # Casos de uso y DTOs
│   ├── use_cases/
│   └── dtos/
├── infrastructure/     # Implementaciones concretas
│   ├── adapters/       # Adaptadores de repositorios
│   └── persistence/    # Modelos ActiveRecord
└── entry_points/       # Controllers HTTP
    └── http/
```

## Documentación

Ver [HEXAGONAL_SETUP.md](HEXAGONAL_SETUP.md) para documentación completa.

## Endpoints Disponibles

### Usuarios
- `POST /api/v1/users` - Crear usuario
- `GET /api/v1/users/:id` - Obtener usuario

## Configuración de Base de Datos

Credenciales (desarrollo):
- **Host:** localhost
- **Usuario:** postgres
- **Contraseña:** postgres
- **Database:** hexagonal_api_development

Ver `config/database.yml` para más detalles.

## Testing

```bash
rails test
```

## Estilos y Análisis

```bash
bundle exec rubocop
bundle exec brakeman
bundle exec bundler-audit
```

## Arquitectura Hexagonal

La arquitectura hexagonal (también conocida como puertos y adaptadores) permite:
- ✅ Lógica de negocio independiente de frameworks
- ✅ Fácil testing unitario
- ✅ Flexibilidad para cambiar implementaciones
- ✅ Separación clara de responsabilidades

## Próximos Pasos

1. Revisar [HEXAGONAL_SETUP.md](HEXAGONAL_SETUP.md)
2. Explorar ejemplos en `app/domain/entities/user.rb`
3. Crear tus propias entidades y casos de uso
4. Implementar adaptadores según tus necesidades

## Licencia

MIT

