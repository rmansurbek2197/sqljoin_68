CREATE TABLE Users (
  id INT PRIMARY KEY,
  name VARCHAR(255),
  email VARCHAR(255)
);

CREATE TABLE Roles (
  id INT PRIMARY KEY,
  role_name VARCHAR(255)
);

CREATE TABLE User_Roles (
  user_id INT,
  role_id INT,
  FOREIGN KEY (user_id) REFERENCES Users(id),
  FOREIGN KEY (role_id) REFERENCES Roles(id)
);

CREATE TABLE Permissions (
  id INT PRIMARY KEY,
  permission_name VARCHAR(255)
);

CREATE TABLE Role_Permissions (
  role_id INT,
  permission_id INT,
  FOREIGN KEY (role_id) REFERENCES Roles(id),
  FOREIGN KEY (permission_id) REFERENCES Permissions(id)
);

INSERT INTO Users (id, name, email) 
VALUES 
(1, 'John Doe', 'john@example.com'),
(2, 'Jane Doe', 'jane@example.com'),
(3, 'Bob Smith', 'bob@example.com');

INSERT INTO Roles (id, role_name) 
VALUES 
(1, 'Admin'),
(2, 'Moderator'),
(3, 'User');

INSERT INTO User_Roles (user_id, role_id) 
VALUES 
(1, 1),
(2, 2),
(3, 3);

INSERT INTO Permissions (id, permission_name) 
VALUES 
(1, 'Create Post'),
(2, 'Edit Post'),
(3, 'Delete Post');

INSERT INTO Role_Permissions (role_id, permission_id) 
VALUES 
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(2, 2),
(3, 1);

SELECT u.name, r.role_name, p.permission_name 
FROM Users u 
JOIN User_Roles ur ON u.id = ur.user_id 
JOIN Roles r ON ur.role_id = r.id 
JOIN Role_Permissions rp ON r.id = rp.role_id 
JOIN Permissions p ON rp.permission_id = p.id 
ORDER BY u.name, r.role_name, p.permission_name;

SELECT u.name, r.role_name, COUNT(p.permission_name) AS number_of_permissions 
FROM Users u 
JOIN User_Roles ur ON u.id = ur.user_id 
JOIN Roles r ON ur.role_id = r.id 
JOIN Role_Permissions rp ON r.id = rp.role_id 
JOIN Permissions p ON rp.permission_id = p.id 
GROUP BY u.name, r.role_name 
ORDER BY u.name, r.role_name;

SELECT u.name, r.role_name, p.permission_name 
FROM Users u 
JOIN User_Roles ur ON u.id = ur.user_id 
JOIN Roles r ON ur.role_id = r.id 
JOIN Role_Permissions rp ON r.id = rp.role_id 
JOIN Permissions p ON rp.permission_id = p.id 
WHERE u.name = 'John Doe' 
ORDER BY r.role_name, p.permission_name;

SELECT u.name, r.role_name, p.permission_name 
FROM Users u 
JOIN User_Roles ur ON u.id = ur.user_id 
JOIN Roles r ON ur.role_id = r.id 
JOIN Role_Permissions rp ON r.id = rp.role_id 
JOIN Permissions p ON rp.permission_id = p.id 
WHERE r.role_name = 'Admin' 
ORDER BY u.name, p.permission_name;