CREATE TABLE transactions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    action_taken VARCHAR(4) NOT NULL,
    client_id BIGINT,
    CONSTRAINT fk_transactions_client
        FOREIGN KEY (client_id) REFERENCES clients(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    security_id BIGINT,
    CONSTRAINT fk_transactions_security
        FOREIGN KEY (security_id) REFERENCES securities(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    amount INT NOT NULL,
    price_usd FLOAT NOT NULL
);
