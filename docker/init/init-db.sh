#!/bin/bash

# Wait for SQL Server to be ready
echo "Waiting for SQL Server to start..."
sleep 30

# Create database
echo "Creating database..."
/opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P YourStrong@Passw0rd -Q "
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'graalvmdb')
BEGIN
    CREATE DATABASE graalvmdb;
    PRINT 'Database graalvmdb created successfully';
END
ELSE
BEGIN
    PRINT 'Database graalvmdb already exists';
END
"

echo "Database initialization completed."