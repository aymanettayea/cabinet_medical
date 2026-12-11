CREATE DATABASE IF NOT EXISTS cabinet_medical
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE cabinet_medical;

CREATE TABLE patient (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(20),
    email VARCHAR(100),
    date_naissance DATE
);

CREATE TABLE medecin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    specialite VARCHAR(100) NOT NULL,
    telephone VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE rendez_vous (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    medecin_id INT NOT NULL,
    date_heure DATETIME NOT NULL,
    duree INT NOT NULL DEFAULT 30,
    statut VARCHAR(20) NOT NULL DEFAULT 'EN_ATTENTE',

    CONSTRAINT fk_rdv_patient
        FOREIGN KEY (patient_id)
        REFERENCES patient(id),

    CONSTRAINT fk_rdv_medecin
        FOREIGN KEY (medecin_id)
        REFERENCES medecin(id),

    CONSTRAINT chk_duree
        CHECK (duree > 0),

    CONSTRAINT chk_statut
        CHECK (statut IN (
            'EN_ATTENTE',
            'CONFIRME',
            'ANNULE'
        ))
);