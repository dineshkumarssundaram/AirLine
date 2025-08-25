@echo off
echo 🚀 Setting up Airline Platform Development Environment

REM Check prerequisites
echo 📋 Checking prerequisites...

REM Check Java
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Java is not installed. Please install Java 21+
    exit /b 1
)
echo ✅ Java found

REM Check Maven
mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Maven is not installed. Please install Maven 3.9+
    exit /b 1
)
echo ✅ Maven found

REM Check Node.js
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed. Please install Node.js 20+
    exit /b 1
)
echo ✅ Node.js found

REM Check Docker
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker is not installed. Please install Docker
    exit /b 1
)
echo ✅ Docker found

REM Check Docker Compose
docker-compose --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker Compose is not installed. Please install Docker Compose
    exit /b 1
)
echo ✅ Docker Compose found

echo ✅ All prerequisites are satisfied

REM Create necessary directories
echo 📁 Creating project structure...
if not exist logs mkdir logs
if not exist data mkdir data
if not exist data\mysql mkdir data\mysql
if not exist data\redis mkdir data\redis

REM Set up environment variables
echo 🔧 Setting up environment variables...
if not exist .env (
    (
        echo # Database Configuration
        echo MYSQL_ROOT_PASSWORD=rootpassword
        echo MYSQL_USER=airline
        echo MYSQL_PASSWORD=airline123
        echo.
        echo # Redis Configuration
        echo REDIS_PASSWORD=
        echo.
        echo # JWT Configuration
        echo JWT_SECRET=your-super-secret-jwt-key-change-in-production
        echo JWT_EXPIRATION=86400000
        echo.
        echo # Service Ports
        echo USER_SERVICE_PORT=8081
        echo FLIGHT_SERVICE_PORT=8082
        echo BOOKING_SERVICE_PORT=8083
        echo PAYMENT_SERVICE_PORT=8084
        echo NOTIFICATION_SERVICE_PORT=8085
        echo API_GATEWAY_PORT=8080
        echo FRONTEND_PORT=4200
        echo.
        echo # Development Configuration
        echo SPRING_PROFILES_ACTIVE=dev
        echo LOG_LEVEL=DEBUG
    ) > .env
    echo ✅ Created .env file
) else (
    echo ✅ .env file already exists
)

REM Build and start services
echo 🔨 Building and starting services...

REM Start infrastructure services
echo 🐳 Starting infrastructure services...
docker-compose -f infra/docker-compose.yml up -d mysql-user mysql-flight mysql-booking mysql-payment mysql-notification redis

REM Wait for databases to be ready
echo ⏳ Waiting for databases to be ready...
timeout /t 30 /nobreak >nul

REM Build Spring Boot services
echo ☕ Building Spring Boot services...

REM Build service-registry
echo Building service-registry...
cd service-registry
call mvn clean package -DskipTests
cd ..

REM Build config-server
echo Building config-server...
cd config-server
call mvn clean package -DskipTests
cd ..

REM Build microservices
echo Building microservices...
cd user-service
call mvn clean package -DskipTests
cd ..

cd flight-service
call mvn clean package -DskipTests
cd ..

cd booking-service
call mvn clean package -DskipTests
cd ..

cd payment-service
call mvn clean package -DskipTests
cd ..

cd notification-service
call mvn clean package -DskipTests
cd ..

cd api-gateway
call mvn clean package -DskipTests
cd ..

REM Start Spring Boot services
echo 🚀 Starting Spring Boot services...
docker-compose -f infra/docker-compose.yml up -d service-registry config-server

REM Wait for service discovery
echo ⏳ Waiting for service discovery...
timeout /t 20 /nobreak >nul

REM Start microservices
echo Starting microservices...
docker-compose -f infra/docker-compose.yml up -d user-service flight-service booking-service payment-service notification-service

REM Wait for microservices
echo ⏳ Waiting for microservices...
timeout /t 30 /nobreak >nul

REM Start API Gateway
echo Starting API Gateway...
docker-compose -f infra/docker-compose.yml up -d api-gateway

REM Build and start frontend
echo 🌐 Building and starting frontend...
cd frontend
call npm install
call npm run build
cd ..

REM Start frontend
echo Starting frontend...
docker-compose -f infra/docker-compose.yml up -d frontend

echo ✅ Development environment setup completed!

REM Display service status
echo 📊 Service Status:
docker-compose -f infra/docker-compose.yml ps

echo.
echo 🌐 Access URLs:
echo Frontend: http://localhost:4200
echo API Gateway: http://localhost:8080
echo GraphQL: http://localhost:8080/graphql
echo Eureka Dashboard: http://localhost:8761
echo Config Server: http://localhost:8888
echo.
echo 📝 Logs:
echo View logs with: docker-compose -f infra/docker-compose.yml logs -f [service-name]
echo.
echo 🛑 To stop all services:
echo docker-compose -f infra/docker-compose.yml down

pause
