SELECT
    COUNT(*) AS total_courses,
    MIN(prix) AS prix_min,
    MAX(prix) AS prix_max,
    ROUND(AVG(prix), 2) AS prix_avg,
    SUM(members) AS total_members,
    SUM(prix * members) AS total_chiffre_affaires_prix
FROM courses WHERE status = 'publie';

-- +---------------+----------+----------+----------+---------------+-----------------------------+
-- | total_courses | prix_min | prix_max | prix_avg | total_members | total_chiffre_affaires_prix |
-- +---------------+----------+----------+----------+---------------+-----------------------------+
-- |            20 |     0.00 |   250.00 |    77.50 |          3302 |                   182337.00 |
-- +---------------+----------+----------+----------+---------------+-----------------------------+

SELECT niveau, count(*) AS total_niveau FROM courses GROUP BY niveau;

-- +---------------+--------------+
-- | niveau        | total_niveau |
-- +---------------+--------------+
-- | debutant      |            7 |
-- | intermediaire |           11 |
-- | avance        |            7 |
-- +---------------+--------------+

SELECT formateur, SUM(members) AS total_members FROM courses GROUP BY formateur ORDER BY total_members DESC;

-- +---------------------+---------------+
-- | formateur           | total_members |
-- +---------------------+---------------+
-- | Lina Berrada        |           646 |
-- | Karim Tazi          |           574 |
-- | Youssef El Mansouri |           555 |
-- | Hajar Ziani         |           537 |
-- | Omar Alaoui         |           454 |
-- | Mehdi Fassi         |           333 |
-- | Nadia Chraibi       |           300 |
-- | Salma Benali        |           243 |
-- +---------------------+---------------+

SELECT formateur, COUNT(*) AS total_publie FROM courses GROUP BY formateur HAVING count(*) >= 3;

-- +---------------------+--------------+
-- | formateur           | total_publie |
-- +---------------------+--------------+
-- | Youssef El Mansouri |            3 |
-- | Salma Benali        |            3 |
-- | Karim Tazi          |            3 |
-- | Nadia Chraibi       |            3 |
-- | Lina Berrada        |            3 |
-- | Omar Alaoui         |            3 |
-- | Mehdi Fassi         |            4 |
-- | Hajar Ziani         |            3 |
-- +---------------------+--------------+