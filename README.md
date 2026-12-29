# thyme-dock

Containerized Spring Boot API for fetching holdings and transactions from a MariaDB database

# Run Instructions

The application runs through containerized instances of the Spring Boot app thyme-dock and MariaDB.
To run both together: `docker compose up --build -d`
To run just thyme-dock: `docker compose up -d app`
To run just the database: `docker  compose up -d mariadb`

To stop the containers: `docker compose down`
The data in the db is preserved across runs.
