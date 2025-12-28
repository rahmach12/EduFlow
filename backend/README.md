# Backend - EduFlow Microservices

This directory contains all backend microservices for the EduFlow platform.

## Structure

### Infrastructure Services (`infrastructure/`)
Core services that provide essential infrastructure for the microservices ecosystem:

- **api-gateway** (Port 8080): Routes requests, load balancing, and API composition
- **config-server** (Port 8888): Centralized configuration management
- **discovery-service** (Port 8761): Eureka service registry for service discovery

### Business Services (`services/`)
Domain-specific microservices implementing business logic:

- **auth-service** (Port 8088): User authentication, JWT token generation
- **user-service** (Port 8091): User profile management
- **formation-service** (Port 8092): Course catalog and categories
- **inscription-service** (Port 8093): Student enrollment management
- **payment-service** (Port 8094): Payment processing and transaction history

## Build & Run

### Build All Services
```bash
# From backend/ directory
for dir in infrastructure/*/ services/*/; do
  (cd "$dir" && mvn clean install)
done
```

### Run Order (Important!)
1. **config-server** - Must start first
2. **discovery-service** - Second
3. **api-gateway** - Third
4. **Business services** - Can start in any order

```bash
# Example: Start auth-service
cd services/auth-service
mvn spring-boot:run
```

## Configuration

All service configurations are centralized in:
```
infrastructure/config-server/src/main/resources/configurations/
```

Each service has its own `{service-name}.yml` file.

## Database

- **Development**: H2 in-memory database (auto-configured)
- **Production**: MySQL (configure in service yml files)

Access H2 Console: `http://localhost:{service-port}/h2-console`

## Technology Stack

- Java 8
- Spring Boot 2.7.18
- Spring Cloud 2021.0.9
- Spring Data JPA
- Spring Security (JWT)
- H2 Database
- Maven

## Inter-Service Communication

Services communicate via:
- **OpenFeign** clients for synchronous REST calls
- Eureka service discovery for dynamic addressing

## Security

- JWT tokens issued by `auth-service`
- Tokens validated by API Gateway
- BCrypt password encryption
