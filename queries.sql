USE skillnest_db;

SELECT category_id, titre, formateur, prix FROM courses;

-- +-------------+---------------------------------------------+---------------------+--------+
-- | category_id | titre                                       | formateur           | prix   |
-- +-------------+---------------------------------------------+---------------------+--------+
-- |           1 | HTML5 & CSS3 Fundamentals                   | Youssef El Mansouri |   0.00 |
-- |           1 | Modern JavaScript ES6+                      | Youssef El Mansouri | 140.00 |
-- |           1 | React Architecture & Performance            | Salma Benali        |  89.00 |
-- |           1 | REST APIs with Node.js & Express            | Youssef El Mansouri |  59.00 |
-- |           2 | Introduction to Python for Data             | Karim Tazi          |   0.00 |
-- |           2 | Data Analysis with Pandas & Matplotlib      | Karim Tazi          |  69.00 |
-- |           2 | Applied Machine Learning                    | Nadia Chraibi       |  99.00 |
-- |           2 | Neural Networks & Deep Learning             | Nadia Chraibi       | 109.00 |
-- |           3 | UI/UX Design Essentials                     | Lina Berrada        |   0.00 |
-- |           3 | Figma & Advanced Design Systems             | Lina Berrada        |  55.00 |
-- |           3 | User Research & Usability Testing           | Lina Berrada        | 180.00 |
-- |           4 | Web Application Security (OWASP)            | Omar Alaoui         |  79.00 |
-- |           4 | Network Security Fundamentals               | Omar Alaoui         |   0.00 |
-- |           4 | Ethical Hacking & Threat Modeling           | Mehdi Fassi         |  95.00 |
-- |           4 | Incident Response & Recovery                | Mehdi Fassi         |  85.00 |
-- |           5 | Technical SEO & Content Strategy JavaScript | Hajar Ziani         | 150.00 |
-- |           5 | Digital Analytics & CRO                     | Hajar Ziani         |  59.00 |
-- |           5 | Social Media Marketing Basics               | Hajar Ziani         |   0.00 |
-- |           6 | Docker for Developers                       | Mehdi Fassi         |   0.00 |
-- |           6 | CI/CD Pipelines with GitHub Actions         | Salma Benali        |  65.00 |
-- |           6 | Kubernetes in Production JavaScript         | Mehdi Fassi         | 120.00 |
-- |           6 | Infrastructure as Code with Terraform       | Salma Benali        | 140.00 |
-- |           7 | Agile & Scrum in Practice                   | Nadia Chraibi       |   0.00 |
-- |           7 | Product Strategy & Roadmap Planning         | Karim Tazi          | 250.00 |
-- |           7 | Leading Technical & Product Teams           | Omar Alaoui         | 100.00 |
-- +-------------+---------------------------------------------+---------------------+--------+

SELECT * FROM courses WHERE status='publie' AND niveau='debutant' AND langue='fr';

-- +----+-------------+---------------------------+--------------------------------------------------------------------+---------------+----------+--------+-------+------+------+---------+--------+------------------+
-- | id | category_id | titre                     | description                                                        | formateur     | niveau   | langue | hours | prix | note | members | status | date_publication |
-- +----+-------------+---------------------------+--------------------------------------------------------------------+---------------+----------+--------+-------+------+------+---------+--------+------------------+
-- | 94 |           6 | Docker for Developers     | Images, volumes, networks, and local orchestration with Compose.   | Mehdi Fassi   | debutant | fr     |    15 | 0.00 |  4.8 |     188 | publie | 2026-08-24       |
-- | 98 |           7 | Agile & Scrum in Practice | Roles, ceremonies, backlog refinement, and continuous improvement. | Nadia Chraibi | debutant | fr     |    12 | 0.00 |  4.5 |     204 | publie | 2026-09-18       |
-- +----+-------------+---------------------------+--------------------------------------------------------------------+---------------+----------+--------+-------+------+------+---------+--------+------------------+

SELECT * FROM courses WHERE (titre LIKE '%JavaScript%') AND (prix BETWEEN 100 AND 300) AND (langue = 'ar' OR langue = 'en');

-- +----+-------------+---------------------------------------------+------------------------------------------------------------------+---------------------+---------------+--------+-------+--------+------+---------+--------+------------------+
-- | id | category_id | titre                                       | description                                                      | formateur           | niveau        | langue | hours | prix   | note | members | status | date_publication |
-- +----+-------------+---------------------------------------------+------------------------------------------------------------------+---------------------+---------------+--------+-------+--------+------+---------+--------+------------------+
-- | 77 |           1 | Modern JavaScript ES6+                      | Master arrow functions, promises, async/await, and modular code. | Youssef El Mansouri | intermediaire | en     |    20 | 140.00 |  4.8 |     215 | publie | 2026-02-14       |
-- | 91 |           5 | Technical SEO & Content Strategy JavaScript | SEO audits, keyword research, and on-page search optimization.   | Hajar Ziani         | intermediaire | en     |    16 | 150.00 |  4.6 |     140 | publie | 2026-06-21       |
-- +----+-------------+---------------------------------------------+------------------------------------------------------------------+---------------------+---------------+--------+-------+--------+------+---------+--------+------------------+

SELECT * FROM courses ORDER BY note DESC, date_publication DESC LIMIT 5;

-- +----+-------------+-------------------------------------+-----------------------------------------------------------------------------+---------------+---------------+--------+-------+--------+------+---------+--------+------------------+
-- | id | category_id | titre                               | description                                                                 | formateur     | niveau        | langue | hours | prix   | note | members | status | date_publication |
-- +----+-------------+-------------------------------------+-----------------------------------------------------------------------------+---------------+---------------+--------+-------+--------+------+---------+--------+------------------+
-- | 96 |           6 | Kubernetes in Production JavaScript | Pods, deployments, ingress, monitoring, and high availability.              | Mehdi Fassi   | avance        | fr     |    29 | 120.00 |  4.9 |      68 | publie | 2026-11-05       |
-- | 89 |           4 | Ethical Hacking & Threat Modeling   | Reconnaissance, vulnerability assessment, and defense strategies.           | Mehdi Fassi   | avance        | en     |    26 |  95.00 |  4.9 |      77 | publie | 2026-08-12       |
-- | 82 |           2 | Applied Machine Learning            | Regression, classification, cross-validation, and model evaluation.         | Nadia Chraibi | avance        | fr     |    32 |  99.00 |  4.9 |      96 | publie | 2026-05-11       |
-- | 78 |           1 | React Architecture & Performance    | Advanced components, state management, rendering optimization, and testing. | Salma Benali  | avance        | en     |    28 |  89.00 |  4.9 |     128 | publie | 2026-04-08       |
-- | 99 |           7 | Product Strategy & Roadmap Planning | Prioritization frameworks, OKRs, and stakeholder alignment.                 | Karim Tazi    | intermediaire | en     |    18 | 250.00 |  4.8 |     110 | publie | 2026-10-26       |
-- +----+-------------+-------------------------------------+-----------------------------------------------------------------------------+---------------+---------------+--------+-------+--------+------+---------+--------+------------------+

SELECT DISTINCT formateur FROM courses WHERE note IS NULL;

-- Empty set (0.001 sec)