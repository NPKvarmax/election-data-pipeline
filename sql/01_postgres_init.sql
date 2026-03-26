CREATE TABLE votes (
    id SERIAL PRIMARY KEY,
    voter_id VARCHAR(50) UNIQUE,
    candidate_id INT,
    polling_station_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);