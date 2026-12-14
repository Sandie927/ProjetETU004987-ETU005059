PRAGMA foreign_keys = ON;

CREATE TABLE livreur (
    id_livreur INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL,
    telephone TEXT
);

CREATE TABLE moto (
    id_moto INTEGER PRIMARY KEY AUTOINCREMENT,
    immatriculation TEXT NOT NULL UNIQUE,
    marque TEXT NOT NULL,
    modele TEXT NOT NULL
);

CREATE TABLE depot (
    id_depot INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL,
    adresse TEXT NOT NULL
);

CREATE TABLE zone (
    id_zone INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL
);

CREATE TABLE distance_depot_zone (
    id_depot INTEGER,
    id_zone INTEGER,
    distance_km REAL NOT NULL,

    PRIMARY KEY (id_depot, id_zone),

    FOREIGN KEY (id_depot) REFERENCES depot(id_depot),
    FOREIGN KEY (id_zone) REFERENCES zone(id_zone)
);

CREATE TABLE tournee (
    id_tournee INTEGER PRIMARY KEY AUTOINCREMENT,
    debut TEXT NOT NULL,
    fin TEXT NOT NULL,
    recette REAL NOT NULL CHECK (recette >= 0),
    cout_carburant REAL NOT NULL CHECK (cout_carburant >= 0),

    id_livreur INTEGER NOT NULL,
    id_moto INTEGER NOT NULL,
    id_depot INTEGER NOT NULL,
    id_zone INTEGER NOT NULL,

    FOREIGN KEY (id_livreur) REFERENCES livreur(id_livreur),
    FOREIGN KEY (id_moto) REFERENCES moto(id_moto),
    FOREIGN KEY (id_depot) REFERENCES depot(id_depot),
    FOREIGN KEY (id_zone) REFERENCES zone(id_zone)
);

CREATE TABLE panne (
    id_panne INTEGER PRIMARY KEY AUTOINCREMENT,
    date_debut TEXT NOT NULL,
    date_fin TEXT,
    id_moto INTEGER NOT NULL,

    FOREIGN KEY (id_moto) REFERENCES moto(id_moto)
);