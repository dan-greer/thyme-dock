CREATE TABLE holdings (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    client_id BIGINT,
    CONSTRAINT fk_holdings_client
        FOREIGN KEY (client_id) REFERENCES clients(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    security_id BIGINT,
    CONSTRAINT fk_holdings_security
        FOREIGN KEY (security_id) REFERENCES securities(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    currently_held_flag BOOLEAN NOT NULL,
    amount INT NOT NULL,
    price_usd FLOAT NOT NULL
);
