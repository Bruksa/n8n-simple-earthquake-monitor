-- Earthquake History Table
CREATE TABLE IF NOT EXISTS earthquake_checks (
    id SERIAL PRIMARY KEY,
    check_timestamp TIMESTAMP NOT NULL,
    total_count INTEGER NOT NULL,
    significant_count INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Individual Earthquakes Table
CREATE TABLE IF NOT EXISTS earthquakes (
    id SERIAL PRIMARY KEY,
    check_id INTEGER REFERENCES earthquake_checks(id) ON DELETE CASCADE,
    magnitude DECIMAL(3,1) NOT NULL,
    location TEXT NOT NULL,
    earthquake_time TIMESTAMP NOT NULL,
    depth_km DECIMAL(6,2),
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6),
    url TEXT,
    significance INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for performance
CREATE INDEX IF NOT EXISTS idx_earthquake_checks_timestamp ON earthquake_checks(check_timestamp);
CREATE INDEX IF NOT EXISTS idx_earthquakes_magnitude ON earthquakes(magnitude);
CREATE INDEX IF NOT EXISTS idx_earthquakes_time ON earthquakes(earthquake_time);
CREATE INDEX IF NOT EXISTS idx_earthquakes_check_id ON earthquakes(check_id);

-- View for easy querying
CREATE OR REPLACE VIEW earthquake_summary AS
SELECT 
    ec.check_timestamp,
    ec.total_count,
    ec.significant_count,
    COUNT(e.id) as stored_earthquakes,
    MAX(e.magnitude) as max_magnitude,
    MIN(e.magnitude) as min_magnitude,
    AVG(e.magnitude) as avg_magnitude
FROM earthquake_checks ec
LEFT JOIN earthquakes e ON e.check_id = ec.id
GROUP BY ec.id, ec.check_timestamp, ec.total_count, ec.significant_count
ORDER BY ec.check_timestamp DESC;

