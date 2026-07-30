DELIMITER //
CREATE PROCEDURE LogExcavation(IN p_dino_id INT, IN p_site_id INT, IN p_bone VARCHAR(50))
BEGIN
    INSERT INTO excavations (dino_id, site_id, bone_type, condition_rating) 
    VALUES (p_dino_id, p_site_id, p_bone, NULL);
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE GetSiteSummary(IN p_site_id INT)
BEGIN
    SELECT f.location_name, f.geological_formation, COUNT(e.find_id) AS total_bones_found
    FROM fossil_sites f
    LEFT JOIN excavations e ON f.site_id = e.site_id
    WHERE f.site_id = p_site_id
    GROUP BY f.site_id;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE UpdateConditionRating(IN p_find_id INT, IN p_new_rating INT)
BEGIN
    UPDATE excavations 
    SET condition_rating = p_new_rating 
    WHERE find_id = p_find_id;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE SafeDeleteDinosaur(IN p_dino_id INT)
BEGIN
    -- Delete the dependent rows in excavations first
    DELETE FROM excavations WHERE dino_id = p_dino_id;
    -- Then safely delete the dinosaur
    DELETE FROM dinosaurs WHERE dino_id = p_dino_id;
END //
DELIMITER ;