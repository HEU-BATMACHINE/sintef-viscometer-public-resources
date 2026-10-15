COPY viscositymeasurements (
    point_no,
    shear_rate,
    shear_stress,
    viscosity,
    temperature,
    torque,
    status,
    test,
    interval,
    file,
    run_id,
    measurement_index
)
FROM 'data\processed\slurry_viscosities_all_with_measurement_index.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
);