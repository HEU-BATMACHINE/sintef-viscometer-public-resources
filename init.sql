CREATE TABLE viscositymeasurements (
    point_no INTEGER,
    shear_rate DOUBLE PRECISION,
    shear_stress DOUBLE PRECISION,
    viscosity DOUBLE PRECISION,
    temperature DOUBLE PRECISION,
    torque DOUBLE PRECISION,
    status VARCHAR(100),
    test VARCHAR(255),
    interval VARCHAR(100),
    file VARCHAR(500),
    run_id VARCHAR(255),
    measurement_index INTEGER
);