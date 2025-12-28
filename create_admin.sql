-- Script pour créer un utilisateur admin
-- Le mot de passe "admin123" est encodé en BCrypt

-- Pour auth-service database
USE auth_db;

-- Supprimer l'utilisateur admin s'il existe déjà
DELETE FROM users WHERE email = 'admin@admin.com';

-- Créer l'utilisateur admin
-- Mot de passe: admin123 (encodé en BCrypt avec strength 10)
INSERT INTO users (email, password, name, role) 
VALUES ('admin@admin.com', '$2a$10$8.UnVuG9HHgffUDAlk8qfOuVGkqRzgVymGe07xd00DMxs.AQubh4a', 'Admin', 'ROLE_ADMIN');

-- Créer un utilisateur étudiant pour les tests
DELETE FROM users WHERE email = 'etudiant@test.com';

INSERT INTO users (email, password, name, role) 
VALUES ('etudiant@test.com', '$2a$10$8.UnVuG9HHgffUDAlk8qfOuVGkqRzgVymGe07xd00DMxs.AQubh4a', 'Étudiant Test', 'ROLE_USER');

-- Afficher les utilisateurs créés
SELECT id, email, name, role FROM users;
