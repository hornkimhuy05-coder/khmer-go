-- Seed: Sample users data
INSERT INTO users (name, email, password_hash, phone, role) VALUES
('Admin User', 'admin@khmergo.com', '$2a$10$examplehashedpassword1', '+855 12 345 678', 'admin'),
('Sok Dara', 'sokdara@example.com', '$2a$10$examplehashedpassword2', '+855 12 111 222', 'user'),
('Chan Sophea', 'chansophea@example.com', '$2a$10$examplehashedpassword3', '+855 12 333 444', 'user');
