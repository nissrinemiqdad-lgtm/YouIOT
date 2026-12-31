CREATE TABLE locations (
    id_location SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    adress VARCHAR(200) NOT NULL,
    description VARCHAR(800)
);

CREATE TABLE devises (
    id_devise SERIAL PRIMARY KEY,
    num_serie VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    status VARCHAR(100) NOT NULL,
    id_location INT NOT NULL,
    FOREIGN KEY (id_location)
        REFERENCES locations(id_location)
        ON DELETE CASCADE
);

CREATE TABLE capteurs (
    id_capteur SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    type VARCHAR(50) CHECK (
        type IN (
            'Capteur de temperature',
            'Capteur humidite',
            'Capteur de mouvement',
            'Capteur de pression',
            'Capteur de luminosite'
        )
    ),
    unite VARCHAR(10) NOT NULL,
    id_devise INT NOT NULL,
    FOREIGN KEY (id_devise)
        REFERENCES devises(id_devise)
        ON DELETE CASCADE
);


CREATE TABLE mesures (
    id_mesure SERIAL PRIMARY KEY,
    valeur DECIMAL NOT NULL,
    date TIMESTAMP NOT NULL,
    id_capteur INT NOT NULL,
    FOREIGN KEY (id_capteur)
        REFERENCES capteurs(id_capteur)
        ON DELETE CASCADE
);

CREATE TABLE les_groups (
    id_group SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE devises_groups (
    id_Devises_groups SERIAL PRIMARY KEY,
    id_devises INT NOT NULL,
    FOREIGN KEY (id_devises)
        REFERENCES devises(id_devise)
        ON DELETE CASCADE,
    id_group INT NOT NULL,
    FOREIGN KEY (id_group)
        REFERENCES les_groups(id_group)
        ON DELETE CASCADE
);


INSERT INTO locations (name, adress, description)
VALUES
('Pharmacie', 'Rue Nakhil Marrakech', 'ParaPharmacie'),
('Ariha', 'Rue EL Nakhil Marrakech', 'Ecole Prive'),
('Lycee', 'SYBA Marrakech', 'Lycee public'),
('EL Naser', 'M.Avenue Marrakech', 'clinique');

INSERT INTO devises (num_serie, name, status, id_location)
VALUES
('DEV-001', 'Thermostat connecte', 'Online', 1),
('DEV-002', 'Capteur intelligent', 'Offline', 2),
('DEV-003', 'Camera connectee', 'Offline', 3),
('DEV-004', 'Compteur intelligent', 'Maintenance', 1),
('DEV-005', 'Alarme connectee', 'Online', 4);

INSERT INTO capteurs (name, type, unite, id_devise)
VALUES
('cap1', 'Capteur de temperature', 'C', 3),
('cap2', 'Capteur humidite', '%', 5),
('cap3', 'Capteur de mouvement', 'Detection', 2),
('cap4', 'Capteur de pression', 'hPa', 1),
('cap5', 'Capteur de luminosite', 'lux', 2);

INSERT INTO mesures (valeur, date, id_capteur)
VALUES
(20.30, '2025-10-10 00:20:23', 5),
(20, '2030-04-05 15:02:14', 4),
(13.04, '2030-12-10 20:15:20', 5),
(50.30, '2030-10-10 12:20:03', 3),
(80, '2030-05-02 14:05:12', 4);

INSERT INTO les_groups (name, description)
VALUES
('thermostat connecte', 'Controle de la temperature'),
('Camera IP', 'Surveillance a distance'),
('Alarme intelligente', 'Detection des intrusions'),
('Compteur electrique', 'Suivi de la consommations electrique'),
('Eclairage intellegent', 'Controle de l''eclairage');

INSERT INTO devises_groups ( id_devises , id_group)
     VALUES ( 1 , 2 ) ,
     (2, 2),
     (3,2),
     (4,2),
     (3,1); 