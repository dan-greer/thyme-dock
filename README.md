# thyme-dock

Containerized Spring Boot API for fetching holdings and transactions from a MariaDB database

# Run Instructions

The application runs through containerized instances of the Spring Boot app thyme-dock and MariaDB. <br>
To run both together: `docker compose up --build -d` <br>
To run just thyme-dock: `docker compose up -d app` <br>
To run just the database: `docker  compose up -d mariadb` <br>

Health checks are included on both the MariaDB and thyme-dock containers.
To check their health: `docker ps` <br>

To stop the containers: `docker compose down` <br>
The data in the db is preserved across runs, unless the `-v` argument is added to the command stopping the containers.

# Design Decisions

- Domain vs Function folder struction: Domain chosen for easy future expansion. Rather than have a `controllers` folder with many controller files in it, each domain has its own `Controller.java` file. This keeps folders small, purposeful, and complete. This means any individual folder could be pulled out into it's own microservice if needed in the future. The tradeoff is if any one `Controller.java` file grows large, it could be hard to navigate, but that can be remedied by breaking it down into smaller, more direct `Controller.java` files, i.e. `HoldingsController.java` for lists of holdings and `HoldingsDetailController.java` to get a specific holding's information.
- Flyway vs Liquibase database migration management: Flyway chosen due to simplicity. This project doesn't require complex database migrations, and it doesn't need gated deployments for CI/CD pipelines. If this were an enterprise-level application, Liquibase would most likely be the better choice.
