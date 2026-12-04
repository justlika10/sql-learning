
-- Dataset: Public Transport
-- Topic: SELECT and WHERE

CREATE TABLE transport (
    date TEXT,
    route_id TEXT,
    stop_id TEXT,
    stop_name TEXT,
    delay_min INTEGER,
    passengers INTEGER
);

INSERT INTO transport (
    date,
    route_id,
    stop_id,
    stop_name,
    delay_min,
    passengers
)
VALUES
('2026-11-01', 'R1', 'S1', 'Central', 8, 22),
('2026-11-01', 'R1', 'S2', 'Market', 15, 30),
('2026-11-01', 'R1', 'S3', 'Station', 4, 18),
('2026-11-01', 'R2', 'S1', 'Central', 12, 35),
('2026-11-01', 'R2', 'S4', 'University', 20, 40),
('2026-11-01', 'R2', 'S5', 'Hospital', 6, 15),
('2026-11-02', 'R1', 'S1', 'Central', 10, 25),
('2026-11-02', 'R1', 'S2', 'Market', 18, 32),
('2026-11-02', 'R2', 'S4', 'University', 25, 42),
('2026-11-02', 'R2', 'S5', 'Hospital', 9, 17);
