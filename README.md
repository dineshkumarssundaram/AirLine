# 🚀 Airline Platform - Complete Microservices Architecture

A production-ready airline booking platform built with Spring Boot 3 microservices, Spring Cloud Gateway, Netflix DGS GraphQL, and Angular 17+ frontend.

## 🏗️ Architecture Overview

### **Backend Services**
- ✅ **Service Registry** (Eureka) - Port 8761
- ✅ **Config Server** (Spring Cloud Config) - Port 8888  
- ✅ **API Gateway** (Spring Cloud Gateway + Netflix DGS) - Port 8080
- ✅ **User Service** - Port 8081
- 🔄 **Flight Service** - Port 8082 (In Progress)
- 🔄 **Booking Service** - Port 8083 (In Progress)
- 🔄 **Payment Service** - Port 8084 (In Progress)
- 🔄 **Notification Service** - Port 8085 (In Progress)

### **Frontend**
- ✅ **Angular 17+** with NgRx, Apollo GraphQL, Angular Material

### **Infrastructure**
- ✅ **Docker Compose** for local development
- ✅ **Kubernetes** with Kustomize overlays
- ✅ **GitHub Actions** CI/CD pipelines
- ✅ **MySQL 8** per service with Flyway migrations
- ✅ **Redis** for caching and rate limiting

## 🚀 Quick Start

### Prerequisites
- Java 21+
- Maven 3.9+
- Node.js 20+
- Docker Desktop
- Docker Compose v2

### Development Setup

1. **Clone and setup**
   ```bash
   git clone <repository-url>
   cd airline-platform
   ```

2. **Run the setup script**
   ```bash
   # Windows
   scripts\dev-setup.bat
   
   # Linux/Mac
   chmod +x scripts/dev-setup.sh
   ./scripts/dev-setup.sh
   ```

3. **Test connections**
   ```bash
   # Windows
   scripts\test-connections.bat
   
   # Linux/Mac
   ./scripts/test-connections.sh
   ```

### Manual Setup

1. **Start infrastructure services**
   ```bash
   docker-compose -f infra/docker-compose.yml up -d mysql-user mysql-flight mysql-booking mysql-payment mysql-notification redis
   ```

2. **Build and start Spring Boot services**
   ```bash
   # Build all services
   mvn clean package -DskipTests
   
   # Start services in order
   docker-compose -f infra/docker-compose.yml up -d service-registry config-server
   docker-compose -f infra/docker-compose.yml up -d user-service flight-service booking-service payment-service notification-service
   docker-compose -f infra/docker-compose.yml up -d api-gateway
   ```

3. **Start frontend**
   ```bash
   cd frontend
   npm install
   npm start
   ```

## 🌐 Access URLs

- **Frontend**: http://localhost:4200
- **API Gateway**: http://localhost:8080
- **GraphQL**: http://localhost:8080/graphql
- **Eureka Dashboard**: http://localhost:8761
- **Config Server**: http://localhost:8888

## 📊 Service Status

### ✅ Completed Services

#### **Service Registry** (`service-registry/`)
- ✅ Spring Boot 3.3.0 with Eureka Server
- ✅ Health checks and monitoring
- ✅ Profile-specific configurations (dev/test/prod/docker)
- ✅ Docker containerization

#### **Config Server** (`config-server/`)
- ✅ Spring Cloud Config Server
- ✅ Git backend configuration
- ✅ Health endpoints and monitoring
- ✅ Docker containerization

#### **API Gateway** (`api-gateway/`)
- ✅ Spring Cloud Gateway with service discovery
- ✅ Netflix DGS GraphQL integration
- ✅ Rate limiting with Redis
- ✅ Circuit breakers with Resilience4j
- ✅ JWT authentication
- ✅ CORS configuration
- ✅ Fallback endpoints
- ✅ GraphQL schema definition

#### **User Service** (`user-service/`)
- ✅ Spring Boot with JPA and Security
- ✅ JWT authentication and authorization
- ✅ MySQL database with Flyway migrations
- ✅ User registration and login
- ✅ Profile management
- ✅ Docker containerization

#### **Infrastructure**
- ✅ Docker Compose configuration with health checks
- ✅ Kubernetes base manifests and overlays
- ✅ GitHub Actions CI/CD workflows
- ✅ Development and production configurations
- ✅ Connection testing scripts

### 🔄 In Progress

#### **Flight Service** (`flight-service/`)
- 🔄 Flight search and management
- 🔄 Seat inventory management
- 🔄 Schedule management

#### **Booking Service** (`booking-service/`)
- 🔄 Booking lifecycle management
- 🔄 PNR generation
- 🔄 Cancellation handling

#### **Payment Service** (`payment-service/`)
- 🔄 Payment processing
- 🔄 Callback handling
- 🔄 Transaction management

#### **Notification Service** (`notification-service/`)
- 🔄 Email/SMS notifications
- 🔄 Notification templates
- 🔄 Delivery tracking

## 🧪 Testing

### GraphQL Queries

```graphql
# Search flights
query {
  searchFlights(from: "MAA", to: "BLR", date: "2024-12-25") {
    code
    origin
    destination
    departAt
    arriveAt
    price
    seatsLeft
  }
}

# User registration
mutation {
  register(name: "Test User", email: "test@example.com", password: "password123") {
    token
    user {
      id
      name
      email
    }
  }
}
```

### REST Endpoints

```bash
# Health checks
curl http://localhost:8080/actuator/health
curl http://localhost:8081/actuator/health

# User registration
curl -X POST http://localhost:8080/api/users/register \
  -H "Content-Type: application/json" \
  -d '{"name":"Test User","email":"test@example.com","password":"password123"}'
```

## 🔧 Configuration

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `SPRING_PROFILES_ACTIVE` | Spring profile | `dev` |
| `MYSQL_ROOT_PASSWORD` | MySQL root password | `rootpassword` |
| `MYSQL_USER` | MySQL user | `airline` |
| `MYSQL_PASSWORD` | MySQL password | `airline123` |
| `JWT_SECRET` | JWT signing secret | `your-super-secret-jwt-key` |

### Port Configuration

| Service | Port | Description |
|---------|------|-------------|
| Frontend | 4200 | Angular application |
| API Gateway | 8080 | Spring Cloud Gateway |
| Service Registry | 8761 | Eureka Server |
| Config Server | 8888 | Spring Cloud Config |
| User Service | 8081 | User management |
| Flight Service | 8082 | Flight operations |
| Booking Service | 8083 | Booking management |
| Payment Service | 8084 | Payment processing |
| Notification Service | 8085 | Notifications |

## 🚀 Deployment

### Development
```bash
docker-compose -f infra/docker-compose.yml up --build
```

### Production
```bash
kubectl apply -k infra/k8s/overlays/prod/
```

## 📝 Documentation

- [Deployment Guide](docs/deployment.md)
- [Architecture Decisions](DECISIONS.md)
- [API Documentation](docs/api.md)

## 🔍 Troubleshooting

### Common Issues

1. **Service not starting**: Check logs with `docker-compose logs [service-name]`
2. **Database connection**: Verify MySQL is running and accessible
3. **Service discovery**: Ensure Eureka is running before other services
4. **Rate limiting**: Check Redis connection and configuration

### Health Checks
```bash
# Test all services
scripts/test-connections.bat

# Manual health checks
curl http://localhost:8080/actuator/health  # API Gateway
curl http://localhost:8081/actuator/health  # User Service
curl http://localhost:8761/actuator/health  # Service Registry
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

**Status**: 🟡 In Progress - Core infrastructure and user service completed. Remaining microservices in development.
