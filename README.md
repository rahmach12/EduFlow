# 🎓 EduFlow - Microservices E-Learning Platform

[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-2.7.18-green.svg)](https://spring.io/projects/spring-boot)
[![Spring Cloud](https://img.shields.io/badge/Spring%20Cloud-2021.0.9-blue.svg)](https://spring.io/projects/spring-cloud)
[![Angular](https://img.shields.io/badge/Angular-16-red.svg)](https://angular.io/)
[![Java](https://img.shields.io/badge/Java-1.8-orange.svg)](https://www.oracle.com/java/)

EduFlow is a modern, scalable e-learning platform built with microservices architecture. It provides a complete solution for managing educational courses, student enrollments, and payments.

## 🏗️ Architecture Overview

```
EduFlow/
├── backend/
│   ├── infrastructure/       # Core infrastructure services
│   │   ├── api-gateway/      # API Gateway (Port: 8080)
│   │   ├── config-server/    # Configuration Server (Port: 8888)
│   │   └── discovery-service # Eureka Server (Port: 8761)
│   └── services/             # Business microservices
│       ├── auth-service/     # Authentication & JWT (Port: 8088)
│       ├── user-service/     # User Management (Port: 8091)
│       ├── formation-service # Course Catalog (Port: 8092)
│       ├── inscription-service # Enrollment Management (Port: 8093)
│       └── payment-service/  # Payment Processing (Port: 8094)
├── frontend/                 # Angular SPA (Port: 4200)
└── docs/                     # Documentation & Reports
```

## 🚀 Technologies

### Backend
- **Java 1.8**
- **Spring Boot 2.7.18** - Core framework
- **Spring Cloud 2021.0.9** - Microservices ecosystem
  - Eureka - Service Discovery
  - Spring Cloud Gateway - API Gateway
  - Spring Cloud Config - Centralized Configuration
  - OpenFeign - Inter-service Communication
- **Spring Security** - JWT-based Authentication
- **Spring Data JPA** - Database ORM
- **H2 Database** - In-memory database (dev)
- **MySQL** - Production database
- **Maven** - Build & Dependency Management

### Frontend
- **Angular 16** - SPA Framework
- **TypeScript** - Type-safe development
- **RxJS** - Reactive programming
- **Angular Router** - Navigation
- **HTTP Client** - API communication

### DevOps
- **Docker** - Containerization
- **Docker Compose** - Multi-container orchestration

## 📋 Prerequisites

- **Java JDK 8+**
- **Maven 3.6+**
- **Node.js 16+** & npm
- **Angular CLI** (`npm install -g @angular/cli`)
- **Docker** (optional, for containerized deployment)

## 🏃 Quick Start

### 1. Start Infrastructure Services

```bash
# Start Config Server first
cd backend/infrastructure/config-server
mvn spring-boot:run

# Start Discovery Service (Eureka)
cd backend/infrastructure/discovery-service
mvn spring-boot:run

# Start API Gateway
cd backend/infrastructure/api-gateway
mvn spring-boot:run
```

**Wait for services to register with Eureka** (check http://localhost:8761)

### 2. Start Business Services

```bash
# Auth Service
cd backend/services/auth-service
mvn spring-boot:run

# User Service
cd backend/services/user-service
mvn spring-boot:run

# Formation Service
cd backend/services/formation-service
mvn spring-boot:run

# Inscription Service
cd backend/services/inscription-service
mvn spring-boot:run

# Payment Service
cd backend/services/payment-service
mvn spring-boot:run
```

### 3. Start Frontend

```bash
cd frontend
npm install
ng serve
```

Navigate to `http://localhost:4200`

## 🐳 Docker Deployment

```bash
# Build all services
mvn clean install -DskipTests

# Start with Docker Compose
docker-compose up -d
```

## 🔑 Service Endpoints

| Service | Port | URL | Description |
|---------|------|-----|-------------|
| API Gateway | 8080 | http://localhost:8080 | Main entry point |
| Eureka Dashboard | 8761 | http://localhost:8761 | Service registry UI |
| Config Server | 8888 | http://localhost:8888 | Configuration management |
| Auth Service | 8088 | http://localhost:8088 | Authentication |
| User Service | 8091 | http://localhost:8091 | User profiles |
| Formation Service | 8092 | http://localhost:8092 | Course catalog |
| Inscription Service | 8093 | http://localhost:8093 | Student enrollments |
| Payment Service | 8094 | http://localhost:8094 | Payment processing |
| Frontend | 4200 | http://localhost:4200 | Angular UI |

## 🧪 API Testing

Import the Postman collection:
- `EduFlow_Master_Collection.postman_collection.json`

### Authentication Flow

1. **Register**:
   ```
   POST http://localhost:8080/auth/register
   {
     "name": "John Doe",
     "email": "john@example.com",
     "password": "password123",
     "role": "ETUDIANT"
   }
   ```

2. **Login**:
   ```
   POST http://localhost:8080/auth/login
   {
     "username": "john@example.com",
     "password": "password123"
   }
   ```

3. Use the returned JWT token in `Authorization: Bearer <token>` header for all subsequent requests.

## 🏗️ Architecture Details

### Microservices Pattern
- **Service Discovery**: Eureka enables dynamic service registration and discovery
- **API Gateway**: Single entry point for all client requests  
- **Config Server**: Centralized configuration management
- **Inter-service Communication**: OpenFeign for synchronous REST calls
- **Security**: JWT-based stateless authentication

### Data Management
- Each service has its own database (database-per-service pattern)
- H2 in-memory databases for development
- Supports MySQL for production

## 📚 Documentation

Detailed technical documentation available in:
- `docs/RAPPORT_EDUFLOW.pdf` - Complete project report (French)
- `backend/README.md` - Backend architecture details
- `frontend/README.md` - Frontend architecture details

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 👨‍💻 Author

**Rahma CHRIHA**  
5ème Année Génie Logiciel – Groupe F  
Année universitaire 2025-2026

## 📝 License

This is an academic project for educational purposes.

---

**⭐ If this project helped you, please give it a star!**
