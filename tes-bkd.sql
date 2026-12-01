
INSERT INTO users (name, role) VALUES
('Admin', 'admin'),
('Operator1', 'operator'),
('Operator2', 'operator'),
('Operator3', 'operator'),
('Operator4', 'operator'),
('Operator5', 'operator'),
('User1', 'user'),
('User2', 'user'),
('User3', 'user'),
('User4', 'user'),
('User5', 'user'),
('User6', 'user'),
('User7', 'user'),
('User8', 'user'),
('User9', 'user'),
('User10', 'user'),
('User11', 'user'),
('User12', 'user'),
('User13', 'user'),
('User14', 'user');

SELECT id, name, role
FROM users
WHERE role = 'operator';

SELECT u.id, u.name, COUNT(a.id) AS total_kehadiran
FROM users AS u
LEFT JOIN absensi AS a
    ON a.user_id = u.id
   AND a.status = 'h'
GROUP BY u.id, u.name;

SELECT u.id, u.name, u.role
FROM users AS u
WHERE NOT EXISTS (
    SELECT 1
    FROM absensi AS a
    WHERE a.user_id = u.id
      AND a.status = 'h'
);

SELECT id, name, role
FROM users
WHERE role = 'operator';

SELECT u.id, u.name, COUNT(a.id) AS total_kehadiran
FROM users AS u
LEFT JOIN absensi AS a
    ON a.user_id = u.id
   AND a.status = 'h'
GROUP BY u.id, u.name;

SELECT u.id, u.name, u.role
FROM users AS u
WHERE NOT EXISTS (
    SELECT 1
    FROM absensi AS a
    WHERE a.user_id = u.id
      AND a.status = 'h'
);