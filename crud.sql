USE skillnest_db;

INSERT INTO courses (category_id, titre, description, formateur, niveau, langue, hours, prix, note, members) VALUES (1, 'TypeScript for Frontend Engineers', 'Static typing, generics, interfaces, and safe refactoring in web apps.', 'Youssef El Mansouri', 'debutant', 'en', 16, 49.00, 0.0, 0);

UPDATE courses SET status='publie', date_publication=NOW() WHERE formateur='Youssef El Mansouri';

UPDATE courses SET members = members + 1 WHERE id = 1;

UPDATE courses SET prix = prix * 0.8 WHERE prix > 0 AND category_id = 1;

SELECT id FROM courses WHERE id = 40;
DELETE FROM courses WHERE id = 40;

-- THIS IS TESTS FOR CHECK SECURETY ROLES

DELETE FROM categories WHERE id = 1;
-- ERROR 1451 (23000): Cannot delete or update a parent row: a foreign key constraint fails (`skillnest_db`.`courses`, CONSTRAINT `custom_rules` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE)

INSERT INTO courses (category_id, titre, formateur, hours) VALUES (1, 'Cours Test 0h', 'Formateur Test', -1);
-- ERROR 3819 (HY000): Check constraint 'courses_chk_3' is violated.

INSERT INTO categories (nom, description) VALUES ('Web Development', 'Doublon pour tester UNIQUE');
-- ERROR 1062 (23000): Duplicate entry 'Web Development' for key 'categories.nom'