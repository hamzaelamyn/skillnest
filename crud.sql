USE skillnest_db;

INSERT INTO courses (category_id, titre, description, formateur, niveau, langue, hours, prix, note, members) VALUES (1, 'TypeScript for Frontend Engineers', 'Static typing, generics, interfaces, and safe refactoring in web apps.', 'Youssef El Mansouri', 'debutant', 'en', 16, 49.00, 0.0, 0);

UPDATE courses SET status='publie', date_publication=NOW() WHERE formateur='Youssef El Mansouri';

UPDATE courses SET members = members + 1 WHERE id = 1;

UPDATE courses SET prix = prix * 0.8 WHERE category_id = 1;

SELECT id FROM courses WHERE id = 1;
DELETE FROM courses WHERE id = 1;

-- THIS IS TESTS FOR CHECK SECURETY ROLES

DELETE FROM categories WHERE id = 1;

INSERT INTO courses (category_id, titre, formateur, hours) VALUES (1, 'Cours Test 0h', 'Formateur Test', -1);

INSERT INTO categories (nom, description) VALUES ('Web Development', 'Doublon pour tester UNIQUE');