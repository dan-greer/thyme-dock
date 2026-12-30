# thyme-dock

Containerized Spring Boot API for fetching holdings and transactions from a MariaDB database

# Run Instructions

The application runs through containerized instances of the Spring Boot app thyme-dock and MariaDB. <br>
To run both together: `docker compose up --build -d` <br>
To run just thyme-dock: `docker compose up -d app` <br>
To run just the database: `docker  compose up -d mariadb` <br>

Health checks are included on both the MariaDB and thme-dock containers.
To check their health: `docker ps` <br>

To stop the containers: `docker compose down` <br>
The data in the db is preserved across runs.
