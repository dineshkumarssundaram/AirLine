# 🚀 Airline Platform Deployment Guide

This guide covers deployment for development, test, and production environments.

## 📋 Prerequisites

### Development Environment
- Java 21+
- Maven 3.9+
- Node.js 20+
- Docker Desktop
- Docker Compose v2

### Production Environment
- Kubernetes 1.29+
- kubectl
- kustomize v5+
- Helm (optional)

## 🏗️ Environment Setup

### Development Environment

1. **Clone the repository**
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

### Test Environment

1. **Deploy to test environment**
   ```bash
   kubectl apply -k infra/k8s/overlays/test/
   ```

2. **Verify deployment**
   ```bash
   kubectl get pods -n airline-platform-test
   kubectl get services -n airline-platform-test
   ```

### Production Environment

1. **Set up production secrets**
   ```bash
   # Update secrets in infra/k8s/base/secret.yaml
   # Use proper production values
   ```

2. **Deploy to production**
   ```bash
   kubectl apply -k infra/k8s/overlays/prod/
   ```

3. **Verify deployment**
   ```bash
   kubectl get pods -n airline-platform-prod
   kubectl get services -n airline-platform-prod
   ```

## 🔧 Configuration

### Environment Variables

| Variable | Description | Default | Required |
|----------|-------------|---------|----------|
| `SPRING_PROFILES_ACTIVE` | Spring profile | `dev` | Yes |
| `MYSQL_ROOT_PASSWORD` | MySQL root password | `rootpassword` | Yes |
| `MYSQL_USER` | MySQL user | `airline` | Yes |
| `MYSQL_PASSWORD` | MySQL password | `airline123` | Yes |
| `JWT_SECRET` | JWT signing secret | `your-super-secret-jwt-key` | Yes |
| `REDIS_PASSWORD` | Redis password | `` | No |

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

## 🔍 Troubleshooting

### Common Connection Issues

#### 1. Service Registry Not Starting
**Symptoms**: Other services fail to start with connection errors
**Solution**:
```bash
# Check service registry logs
docker-compose -f infra/docker-compose.yml logs service-registry

# Restart service registry
docker-compose -f infra/docker-compose.yml restart service-registry
```

#### 2. Database Connection Issues
**Symptoms**: Services fail to connect to MySQL
**Solution**:
```bash
# Check MySQL logs
docker-compose -f infra/docker-compose.yml logs mysql-user

# Verify MySQL is running
docker-compose -f infra/docker-compose.yml ps mysql-user

# Restart MySQL if needed
docker-compose -f infra/docker-compose.yml restart mysql-user
```

#### 3. Frontend Not Loading
**Symptoms**: Frontend shows connection errors or blank page
**Solution**:
```bash
# Check frontend logs
docker-compose -f infra/docker-compose.yml logs frontend

# Verify API gateway is accessible
curl http://localhost:8080/actuator/health

# Check frontend build
cd frontend
npm run build
```

#### 4. GraphQL Endpoint Not Working
**Symptoms**: GraphQL queries fail
**Solution**:
```bash
# Check API gateway logs
docker-compose -f infra/docker-compose.yml logs api-gateway

# Test GraphQL endpoint
curl -X POST http://localhost:8080/graphql \
  -H "Content-Type: application/json" \
  -d '{"query":"{ __schema { types { name } } }"}'
```

### Health Checks

#### Manual Health Check
```bash
# Test all services
scripts/test-connections.bat

# Or manually test each service
curl http://localhost:8080/actuator/health  # API Gateway
curl http://localhost:8081/actuator/health  # User Service
curl http://localhost:8082/actuator/health  # Flight Service
curl http://localhost:8083/actuator/health  # Booking Service
curl http://localhost:8084/actuator/health  # Payment Service
curl http://localhost:8085/actuator/health  # Notification Service
curl http://localhost:8761/actuator/health  # Service Registry
curl http://localhost:8888/actuator/health  # Config Server
```

#### Kubernetes Health Check
```bash
# Check pod status
kubectl get pods -n airline-platform-dev

# Check service endpoints
kubectl get endpoints -n airline-platform-dev

# Check logs for specific pod
kubectl logs <pod-name> -n airline-platform-dev
```

### Performance Issues

#### High Memory Usage
**Solution**:
```bash
# Check resource usage
docker stats

# Adjust JVM heap size in application.yml
spring:
  jvm:
    args: -Xmx512m -Xms256m
```

#### Slow Database Queries
**Solution**:
```bash
# Check MySQL slow query log
docker exec -it mysql-user mysql -u root -p
SHOW VARIABLES LIKE 'slow_query_log';

# Optimize database indexes
# Add proper indexes to frequently queried columns
```

## 🔒 Security Considerations

### Production Security Checklist

- [ ] Change default passwords
- [ ] Use strong JWT secrets
- [ ] Enable HTTPS
- [ ] Configure CORS properly
- [ ] Set up proper firewall rules
- [ ] Use secrets management
- [ ] Enable audit logging
- [ ] Regular security updates

### SSL/TLS Configuration

```yaml
# In application.yml
server:
  ssl:
    enabled: true
    key-store: classpath:keystore.p12
    key-store-password: ${KEYSTORE_PASSWORD}
    key-store-type: PKCS12
```

## 📊 Monitoring

### Application Metrics

- **Actuator Endpoints**: `/actuator/metrics`
- **Prometheus**: `/actuator/prometheus`
- **Health Checks**: `/actuator/health`

### Logging

```yaml
# Configure logging in application.yml
logging:
  level:
    com.airline: INFO
    org.springframework.web: DEBUG
  file:
    name: logs/application.log
```

## 🚀 CI/CD Pipeline

### GitHub Actions

The project includes automated CI/CD pipelines:

- **Backend CI**: `ci-backend.yml`
- **Frontend CI**: `ci-frontend.yml`
- **Development Deployment**: `deploy-dev.yml`
- **Production Deployment**: `deploy-prod.yml`

### Manual Deployment

```bash
# Build and deploy manually
mvn clean package -DskipTests
docker build -t airline/service:latest .
docker push airline/service:latest
kubectl apply -f k8s/
```

## 📞 Support

For additional support:

1. Check the logs: `docker-compose logs [service-name]`
2. Review the troubleshooting section above
3. Check GitHub Issues for known problems
4. Create a new issue with detailed error information

## 🔄 Updates and Maintenance

### Updating Dependencies

```bash
# Update Spring Boot
mvn versions:use-latest-versions -DincludesList=org.springframework.boot

# Update Angular
ng update @angular/core @angular/cli

# Update Docker images
docker-compose pull
docker-compose up -d
```

### Database Migrations

```bash
# Run Flyway migrations
mvn flyway:migrate

# Check migration status
mvn flyway:info
```

### Backup and Recovery

```bash
# Backup databases
docker exec mysql-user mysqldump -u root -p airline_user > backup_user.sql
docker exec mysql-flight mysqldump -u root -p airline_flight > backup_flight.sql

# Restore databases
docker exec -i mysql-user mysql -u root -p airline_user < backup_user.sql
```
