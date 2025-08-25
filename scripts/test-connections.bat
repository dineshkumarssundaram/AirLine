@echo off
echo 🔍 Testing Airline Platform Connections...

echo.
echo 📊 Testing Infrastructure Services...

REM Test MySQL connections
echo Testing MySQL User Service...
curl -f http://localhost:3306 >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ MySQL User Service is accessible
) else (
    echo ❌ MySQL User Service is not accessible
)

echo Testing MySQL Flight Service...
curl -f http://localhost:3307 >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ MySQL Flight Service is accessible
) else (
    echo ❌ MySQL Flight Service is not accessible
)

echo Testing MySQL Booking Service...
curl -f http://localhost:3308 >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ MySQL Booking Service is accessible
) else (
    echo ❌ MySQL Booking Service is not accessible
)

echo Testing MySQL Payment Service...
curl -f http://localhost:3309 >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ MySQL Payment Service is accessible
) else (
    echo ❌ MySQL Payment Service is not accessible
)

echo Testing MySQL Notification Service...
curl -f http://localhost:3310 >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ MySQL Notification Service is accessible
) else (
    echo ❌ MySQL Notification Service is not accessible
)

REM Test Redis
echo Testing Redis...
curl -f http://localhost:6379 >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Redis is accessible
) else (
    echo ❌ Redis is not accessible
)

echo.
echo 📊 Testing Spring Cloud Services...

REM Test Service Registry
echo Testing Service Registry...
curl -f http://localhost:8761/actuator/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Service Registry is healthy
) else (
    echo ❌ Service Registry is not healthy
)

REM Test Config Server
echo Testing Config Server...
curl -f http://localhost:8888/actuator/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Config Server is healthy
) else (
    echo ❌ Config Server is not healthy
)

echo.
echo 📊 Testing Microservices...

REM Test User Service
echo Testing User Service...
curl -f http://localhost:8081/actuator/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ User Service is healthy
) else (
    echo ❌ User Service is not healthy
)

REM Test Flight Service
echo Testing Flight Service...
curl -f http://localhost:8082/actuator/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Flight Service is healthy
) else (
    echo ❌ Flight Service is not healthy
)

REM Test Booking Service
echo Testing Booking Service...
curl -f http://localhost:8083/actuator/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Booking Service is healthy
) else (
    echo ❌ Booking Service is not healthy
)

REM Test Payment Service
echo Testing Payment Service...
curl -f http://localhost:8084/actuator/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Payment Service is healthy
) else (
    echo ❌ Payment Service is not healthy
)

REM Test Notification Service
echo Testing Notification Service...
curl -f http://localhost:8085/actuator/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Notification Service is healthy
) else (
    echo ❌ Notification Service is not healthy
)

echo.
echo 📊 Testing API Gateway...

REM Test API Gateway
echo Testing API Gateway...
curl -f http://localhost:8080/actuator/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ API Gateway is healthy
) else (
    echo ❌ API Gateway is not healthy
)

REM Test GraphQL endpoint
echo Testing GraphQL endpoint...
curl -f http://localhost:8080/graphql >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ GraphQL endpoint is accessible
) else (
    echo ❌ GraphQL endpoint is not accessible
)

echo.
echo 📊 Testing Frontend...

REM Test Frontend
echo Testing Frontend...
curl -f http://localhost:4200 >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Frontend is accessible
) else (
    echo ❌ Frontend is not accessible
)

echo.
echo 📊 Service Status Summary:
docker-compose -f infra/docker-compose.yml ps

echo.
echo 🌐 Access URLs:
echo Frontend: http://localhost:4200
echo API Gateway: http://localhost:8080
echo GraphQL: http://localhost:8080/graphql
echo Eureka Dashboard: http://localhost:8761
echo Config Server: http://localhost:8888

echo.
echo 📝 Troubleshooting:
echo If any service shows as unhealthy:
echo 1. Check logs: docker-compose -f infra/docker-compose.yml logs [service-name]
echo 2. Restart service: docker-compose -f infra/docker-compose.yml restart [service-name]
echo 3. Rebuild service: docker-compose -f infra/docker-compose.yml up -d --build [service-name]

pause
