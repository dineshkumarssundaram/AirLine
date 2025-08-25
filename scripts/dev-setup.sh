#!/bin/bash

# Airline Platform Development Setup Script
set -e

echo "🚀 Setting up Airline Platform Development Environment"

# Check prerequisites
echo "📋 Checking prerequisites..."

# Check Java
if ! command -v java &> /dev/null; then
    echo "❌ Java is not installed. Please install Java 21+"
    exit 1
fi

JAVA_VERSION=$(java -version 2>&1 | head -n 1 | cut -d'"' -f2 | cut -d'.' -f1)
if [ "$JAVA_VERSION" -lt 21 ]; then
    echo "❌ Java version $JAVA_VERSION detected. Please install Java 21+"
    exit 1
fi
echo "✅ Java $JAVA_VERSION found"

# Check Maven
if ! command -v mvn &> /dev/null; then
    echo "❌ Maven is not installed. Please install Maven 3.9+"
    exit 1
fi
echo "✅ Maven found"

# Check Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 20+"
    exit 1
fi
echo "✅ Node.js found"

# Check Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker"
    exit 1
fi
echo "✅ Docker found"

# Check Docker Compose
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose"
    exit 1
fi
echo "✅ Docker Compose found"

echo "✅ All prerequisites are satisfied"

# Create necessary directories
echo "📁 Creating project structure..."
mkdir -p logs
mkdir -p data/mysql
mkdir -p data/redis

# Set up environment variables
echo "🔧 Setting up environment variables..."
if [ ! -f .env ]; then
    cat > .env << EOF
# Database Configuration
MYSQL_ROOT_PASSWORD=rootpassword
MYSQL_USER=airline
MYSQL_PASSWORD=airline123

# Redis Configuration
REDIS_PASSWORD=

# JWT Configuration
JWT_SECRET=your-super-secret-jwt-key-change-in-production
JWT_EXPIRATION=86400000

# Service Ports
USER_SERVICE_PORT=8081
FLIGHT_SERVICE_PORT=8082
BOOKING_SERVICE_PORT=8083
PAYMENT_SERVICE_PORT=8084
NOTIFICATION_SERVICE_PORT=8085
API_GATEWAY_PORT=8080
FRONTEND_PORT=4200

# Development Configuration
SPRING_PROFILES_ACTIVE=dev
LOG_LEVEL=DEBUG
EOF
    echo "✅ Created .env file"
else
    echo "✅ .env file already exists"
fi

# Build and start services
echo "🔨 Building and starting services..."

# Start infrastructure services
echo "🐳 Starting infrastructure services..."
docker-compose -f infra/docker-compose.yml up -d mysql-user mysql-flight mysql-booking mysql-payment mysql-notification redis

# Wait for databases to be ready
echo "⏳ Waiting for databases to be ready..."
sleep 30

# Build Spring Boot services
echo "☕ Building Spring Boot services..."

# Build service-registry
echo "Building service-registry..."
cd service-registry
mvn clean package -DskipTests
cd ..

# Build config-server
echo "Building config-server..."
cd config-server
mvn clean package -DskipTests
cd ..

# Build microservices
echo "Building microservices..."
cd user-service
mvn clean package -DskipTests
cd ..

cd flight-service
mvn clean package -DskipTests
cd ..

cd booking-service
mvn clean package -DskipTests
cd ..

cd payment-service
mvn clean package -DskipTests
cd ..

cd notification-service
mvn clean package -DskipTests
cd ..

cd api-gateway
mvn clean package -DskipTests
cd ..

# Start Spring Boot services
echo "🚀 Starting Spring Boot services..."
docker-compose -f infra/docker-compose.yml up -d service-registry config-server

# Wait for service discovery
echo "⏳ Waiting for service discovery..."
sleep 20

# Start microservices
echo "Starting microservices..."
docker-compose -f infra/docker-compose.yml up -d user-service flight-service booking-service payment-service notification-service

# Wait for microservices
echo "⏳ Waiting for microservices..."
sleep 30

# Start API Gateway
echo "Starting API Gateway..."
docker-compose -f infra/docker-compose.yml up -d api-gateway

# Build and start frontend
echo "🌐 Building and starting frontend..."
cd frontend
npm install
npm run build
cd ..

# Start frontend
echo "Starting frontend..."
docker-compose -f infra/docker-compose.yml up -d frontend

echo "✅ Development environment setup completed!"

# Display service status
echo "📊 Service Status:"
docker-compose -f infra/docker-compose.yml ps

echo ""
echo "🌐 Access URLs:"
echo "Frontend: http://localhost:4200"
echo "API Gateway: http://localhost:8080"
echo "GraphQL: http://localhost:8080/graphql"
echo "Eureka Dashboard: http://localhost:8761"
echo "Config Server: http://localhost:8888"
echo ""
echo "📝 Logs:"
echo "View logs with: docker-compose -f infra/docker-compose.yml logs -f [service-name]"
echo ""
echo "🛑 To stop all services:"
echo "docker-compose -f infra/docker-compose.yml down"
