-- Ensure the database exists
CREATE DATABASE IF NOT EXISTS thyme-dock_db;

-- Create the user if it doesn't exist and grant all privileges
CREATE USER IF NOT EXISTS 'app_user'@'%' IDENTIFIED BY 'secret';
GRANT ALL PRIVILEGES ON thyme-dock_db.* TO 'app_user'@'%';
FLUSH PRIVILEGES;
