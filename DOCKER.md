# GraalVM Research Project - Docker Setup

## Prerequisites
- Docker and Docker Compose installed
- At least 4GB of available RAM for SQL Server

## Quick Start

### 1. Start SQL Server Only (for Development)
```bash
# Start SQL Server container
docker-compose -f docker-compose.dev.yml up -d

# Wait for SQL Server to be ready
docker-compose -f docker-compose.dev.yml logs -f sqlserver

# Create the database manually (one-time setup)
docker exec graalvm-sqlserver-dev /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P YourStrong@Passw0rd -C -Q "
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'graalvmdb')
BEGIN
    CREATE DATABASE graalvmdb;
    PRINT 'Database graalvmdb created successfully';
END"

# Run your Spring Boot app locally
mvn spring-boot:run
```

### 2. Start Full Application Stack
```bash
# Build and start both SQL Server and the application
docker-compose up --build

# Or run in background
docker-compose up -d --build
```

### 3. Native Image Build and Run
```bash
# Build native image locally first
mvn -Pnative native:compile

# Then start the full stack
docker-compose up --build
```

## Database Connection Details

**SQL Server Container:**
- Host: `localhost` (from host machine) or `sqlserver` (from Docker network)
- Port: `1433`
- Database: `graalvmdb`
- Username: `sa`
- Password: `YourStrong@Passw0rd`

## Database Initialization

**Note**: SQL Server Docker image does not automatically run initialization scripts. You need to create the database manually after the container starts:

```bash
# Create database (run once after starting SQL Server)
docker exec graalvm-sqlserver-dev /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P YourStrong@Passw0rd -C -Q "
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'graalvmdb')
CREATE DATABASE graalvmdb;"

# Verify database exists
docker exec graalvm-sqlserver-dev /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P YourStrong@Passw0rd -C -Q "SELECT name FROM sys.databases WHERE name = 'graalvmdb';"
```

## Useful Commands

```bash
# View logs
docker-compose logs -f app
docker-compose logs -f sqlserver

# Stop services
docker-compose down

# Stop and remove volumes (clears database)
docker-compose down -v

# Connect to SQL Server container
docker exec -it graalvm-sqlserver /opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P YourStrong@Passw0rd

# Rebuild only the app
docker-compose up --build app
```

## Configuration Files

- `docker-compose.yml` - Full application stack
- `docker-compose.dev.yml` - SQL Server only for development
- `application-docker.yml` - Spring Boot configuration for Docker environment
- `Dockerfile` - Multi-stage build for GraalVM native image

## Health Checks

The application includes health checks:
- SQL Server: `http://localhost:1433` (database connection)
- Application: `http://localhost:8080/actuator/health` (Spring Boot Actuator)

## Security Notes

⚠️ **WARNING**: The default SA password is for development only. 
For production, change the password in:
- `docker-compose.yml`
- `docker-compose.dev.yml`
- `application-docker.yml`