# Frontend - EduFlow Angular Application

Modern Single Page Application (SPA) built with Angular 16.

## Features

- 🔐 JWT-based authentication
- 📚 Course catalog browsing
- 📝 Student enrollment management
- 💳 Payment processing interface
- 📊 Admin dashboard
- 🎨 Responsive design

## Technology Stack

- **Angular 16**
- **TypeScript**
- **RxJS** - Reactive programming
- **Angular Router** - Navigation
- **HTTP Interceptors** - Automatic JWT injection

## Setup & Run

### Install Dependencies
```bash
npm install
```

### Development Server
```bash
ng serve
```
Navigate to `http://localhost:4200`. The application will automatically reload if you change any source files.

### Build for Production
```bash
ng build --configuration production
```
Build artifacts will be stored in the `dist/` directory.

## Architecture

### Module Structure
```
src/app/
├── auth/           # Authentication module
├── core/           # Core services & interceptors
├── dashboard/      # Main dashboard
├── models/         # TypeScript interfaces
└── services/       # API services
```

### Key Services

- **AuthService**: Handles login, registration, JWT storage
- **FormationService**: Course catalog API
- **InscriptionService**: Enrollment API
- **PaymentService**: Payment API

### HTTP Interceptor

All API requests automatically include JWT token via HTTP interceptor.

## API Configuration

Backend API base URL: `http://localhost:8080` (API Gateway)

Update in `environment.ts` if needed:
```typescript
export const environment = {
  production: false,
  apiUrl: 'http://localhost:8080'
};
```

## Running Tests

```bash
# Unit tests
ng test

# End-to-end tests
ng e2e
```

## Build

```bash
# Development build
ng build

# Production build
ng build --prod
```
