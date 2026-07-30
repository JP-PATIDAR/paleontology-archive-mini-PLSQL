-- Insert 20 Dinosaurs
INSERT INTO dinosaurs (dino_id, species_name, diet, estimated_weight_tons) VALUES
(1, 'Tyrannosaurus rex', 'Carnivore', 8.40),
(2, 'Triceratops horridus', 'Herbivore', 6.50),
(3, 'Stegosaurus stenops', 'Herbivore', 5.00),
(4, 'Kotasaurus yamanpalliensis', 'Herbivore', 2.50),
(5, 'Indosuchus raptorius', 'Carnivore', 1.20),
(6, 'Bruhathkayosaurus matleyi', 'Herbivore', 75.00),
(7, 'Velociraptor mongoliensis', 'Carnivore', 0.02),
(8, 'Allosaurus fragilis', 'Carnivore', 2.00),
(9, 'Diplodocus carnegii', 'Herbivore', 15.00),
(10, 'Parasaurolophus walkeri', 'Herbivore', 2.50),
(11, 'Rajasaurus narmadensis', 'Carnivore', 3.00),
(12, 'Spinosaurus aegyptiacus', 'Carnivore', 7.50),
(13, 'Giganotosaurus carolinii', 'Carnivore', 8.00),
(14, 'Gallimimus bullatus', 'Omnivore', 0.45),
(15, 'Deinonychus antirrhopus', 'Carnivore', 0.07),
(16, 'Isisaurus colberti', 'Herbivore', 14.00),
(17, 'Ankylosaurus magniventris', 'Herbivore', 4.00),
(18, 'Oviraptor philoceratops', 'Omnivore', 0.02),
(19, 'Barapasaurus tagorei', 'Herbivore', 14.00),
(20, 'Carnotaurus sastrei', 'Carnivore', 1.30);

-- Insert Fossil Sites
INSERT INTO fossil_sites (site_id, location_name, geological_formation) VALUES
(1, 'Hell Creek, Montana, USA', 'Hell Creek Formation'),
(2, 'Utah, USA', 'Morrison Formation'),
(3, 'Telangana, India', 'Kota Formation'),
(4, 'Madhya Pradesh, India', 'Lameta Formation'),
(5, 'Gobi Desert, Mongolia', 'Djadochta Formation'),
(6, 'Alberta, Canada', 'Dinosaur Park Formation'),
(7, 'Patagonia, Argentina', 'Candeleros Formation'),
(8, 'Bahariya Oasis, Egypt', 'Bahariya Formation'),
(9, 'Gujarat, India', 'Lameta Formation'),
(10, 'Maharashtra, India', 'Kota Formation'),
(11, 'Chubut, Argentina', 'La Colonia Formation');

-- Insert Excavations (Linking Dinosaurs to their correct Sites)
INSERT INTO excavations (dino_id, site_id, bone_type, condition_rating) VALUES
-- Hell Creek (T-rex, Triceratops, Ankylosaurus)
(1, 1, 'Femur', 8),
(1, 1, 'Maxilla (Jaw)', 6),
(2, 1, 'Brow Horn', 7),
(17, 1, 'Osteoderm', 8),

-- Morrison (Stegosaurus, Allosaurus, Diplodocus)
(3, 2, 'Dorsal Plate', 9),
(8, 2, 'Premaxilla', 6),
(9, 2, 'Cervical Vertebra', 7),

-- Kota Formation (Kotasaurus, Barapasaurus)
(4, 3, 'Ilium (Pelvis)', 6),
(19, 10, 'Sacrum', 8),
(19, 10, 'Femur', 7),

-- Lameta Formation (Indosuchus, Bruhathkayosaurus, Rajasaurus, Isisaurus)
(5, 4, 'Skull Fragment', 5),
(6, 4, 'Tibia', 4),
(11, 9, 'Braincase', 6),
(16, 9, 'Coprolite', 9),

-- Djadochta Formation (Velociraptor, Gallimimus, Oviraptor)
(7, 5, 'Sickle Claw', 9),
(14, 5, 'Tibia', 8),
(18, 5, 'Skull', 9),

-- Dinosaur Park (Parasaurolophus)
(10, 6, 'Cranial Crest', 8),

-- Candeleros & La Colonia (Giganotosaurus, Carnotaurus)
(13, 7, 'Maxilla', 6),
(20, 11, 'Frontal Horn', 8),

-- Bahariya (Spinosaurus)
(12, 8, 'Neural Spine', 4);