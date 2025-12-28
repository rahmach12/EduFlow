# 🔐 Guide de Connexion - Système de Formations

## Méthode 1 : Créer un compte administrateur via l'API (RECOMMANDÉ)

### Option A : Via PowerShell

```powershell
# Créer un compte Admin
$adminBody = @{
    email = 'admin@admin.com'
    password = 'admin123'
    name = 'Administrateur'
    role = 'ROLE_ADMIN'
} | ConvertTo-Json

Invoke-RestMethod -Uri 'http://localhost:8080/auth-service/auth/register' `
    -Method POST `
    -Body $adminBody `
    -ContentType 'application/json'

# Créer un compte Étudiant
$studentBody = @{
    email = 'etudiant@test.com'
    password = 'etudiant123'
    name = 'Étudiant Test'
    role = 'ROLE_USER'
} | ConvertTo-Json

Invoke-RestMethod -Uri 'http://localhost:8080/auth-service/auth/register' `
    -Method POST `
    -Body $studentBody `
    -ContentType 'application/json'
```

### Option B : Via l'interface d'inscription

1. Allez sur http://localhost:4200
2. Cliquez sur "S'inscrire gratuitement"
3. Remplissez le formulaire :
   - **Nom complet** : Admin
   - **Email** : admin@admin.com
   - **Mot de passe** : admin123
4. Cliquez sur "Créer mon compte"

⚠️ **IMPORTANT** : Les comptes créés via l'interface auront le rôle `ROLE_USER` par défaut.
Pour avoir un compte admin, utilisez PowerShell (Option A) ou modifiez directement dans la base H2 (Méthode 2).

## Méthode 2 : Via la Console H2 (Base de données)

### Étapes :

1. **Accéder à la console H2** :
   - Ouvrez votre navigateur
   - Allez sur : http://localhost:8088/h2-console

2. **Configurer la connexion** :
   - **JDBC URL** : `jdbc:h2:mem:auth_db`
   - **User Name** : `sa`
   - **Password** : (laissez vide)
   - Cliquez sur "Connect"

3. **Exécuter le SQL** :

```sql
-- Créer un admin (mot de passe : admin123)
INSERT INTO USERS (EMAIL, PASSWORD, NAME, ROLE) 
VALUES ('admin@admin.com', 
        '$2a$10$8.UnVuG9HHgffUDAlk8qfOuVGkqRzgVymGe07xd00DMxs.AQubh4a', 
        'Admin', 
        'ROLE_ADMIN');

-- Créer un étudiant (mot de passe : etudiant123)
INSERT INTO USERS (EMAIL, PASSWORD, NAME, ROLE) 
VALUES ('etudiant@test.com', 
        '$2a$10$8.UnVuG9HHgffUDAlk8qfOuVGkqRzgVymGe07xd00DMxs.AQubh4a', 
        'Étudiant Test', 
        'ROLE_USER');

-- Vérifier les utilisateurs créés
SELECT * FROM USERS;
```

## 📝 Identifiants de Connexion

Après avoir créé les comptes, utilisez ces identifiants :

### Compte Administrateur
- **Email** : `admin@admin.com`
- **Mot de passe** : `admin123`
- **Accès** : Tableau de bord admin avec gestion des formations

### Compte Étudiant
- **Email** : `etudiant@test.com`
- **Mot de passe** : `etudiant123`
- **Accès** : Catalogue de formations et inscriptions

## 🚀 Se Connecter

1. Allez sur http://localhost:4200
2. Entrez l'email et le mot de passe
3. Cliquez sur "Se connecter"
4. Vous serez redirigé vers :
   - **Admin** → `/admin` (Dashboard administrateur)
   - **Étudiant** → `/etudiant` (Catalogue de formations)

## 🔧 Dépannage

### Si la connexion échoue :

1. **Vérifiez que tous les services sont démarrés** :
   - Discovery Service (port 8761)
   - Config Server (port 8888)
   - API Gateway (port 8080)
   - Auth Service (port 8088)
   - Frontend Angular (port 4200)

2. **Vérifiez les logs** du auth-service pour voir les erreurs

3. **Réinitialisez la base de données** :
   - La base H2 est en mémoire, redémarrez simplement le auth-service

4. **Test direct de l'API** :
```powershell
# Test de connexion
$loginBody = @{
    email = 'admin@admin.com'
    password = 'admin123'
} | ConvertTo-Json

Invoke-RestMethod -Uri 'http://localhost:8080/auth-service/auth/login' `
    -Method POST `
    -Body $loginBody `
    -ContentType 'application/json'
```

## 📊 Accès aux Consoles

- **Frontend** : http://localhost:4200
- **Eureka Dashboard** : http://localhost:8761
- **H2 Console (Auth DB)** : http://localhost:8088/h2-console
- **API Gateway** : http://localhost:8080

---

💡 **Note** : Les mots de passe sont hashés avec BCrypt (strength 10)
