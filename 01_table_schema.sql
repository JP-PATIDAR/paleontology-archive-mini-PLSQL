CREATE DATABASE paleontology_archive;
USE paleontology_archive;

CREATE TABLE dinosaurs (
    dino_id INT AUTO_INCREMENT PRIMARY KEY,
    species_name VARCHAR(100) NOT NULL,
    diet ENUM('Herbivore', 'Carnivore', 'Omnivore'),
    estimated_weight_tons DECIMAL(6,2)
);

CREATE TABLE fossil_sites (
    site_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(150) NOT NULL,
    geological_formation VARCHAR(100)
);

CREATE TABLE excavations (
    find_id INT AUTO_INCREMENT PRIMARY KEY,
    dino_id INT,
    site_id INT,
    bone_type VARCHAR(50),
    condition_rating INT, 
    FOREIGN KEY (dino_id) REFERENCES dinosaurs(dino_id),
    FOREIGN KEY (site_id) REFERENCES fossil_sites(site_id)
);