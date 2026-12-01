CREATE TABLE trams (
    tram_number SERIAL PRIMARY KEY,
    depot_number INTEGER NOT NULL,
    model VARCHAR(50) NOT NULL,
    build_year INTEGER NOT NULL,
    overhaul_date DATE,
    total_seats INTEGER NOT NULL,
    seated_places INTEGER NOT NULL,
    tram_length NUMERIC(5, 2) NOT NULL,
    bogies_count INTEGER NOT NULL,
    sections_count INTEGER NOT NULL
);

CREATE TABLE track_occupancy (
    depot_number INTEGER NOT NULL,
    track_number INTEGER NOT NULL,
    arrival_time TIMESTAMP NOT NULL,
    departure_time TIMESTAMP,
    tram_number INTEGER NOT NULL,
    additional_info TEXT,
    PRIMARY KEY (depot_number, track_number, arrival_time),
    FOREIGN KEY (tram_number) REFERENCES trams (tram_number)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
