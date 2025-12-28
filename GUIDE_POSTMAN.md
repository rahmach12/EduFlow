# 📮 Guide d'Utilisation de la Collection Postman - EduFlow

## 📥 Installation

### Importer dans Postman

1. **Ouvrez Postman**

2. **Importez la collection** :
   - Cliquez sur "Import" en haut à gauche
   - Glissez-déposez le fichier `EduFlow_API_Collection.postman_collection.json`
   - Ou naviguez pour sélectionner le fichier

3. **Importez l'environnement** (optionnel) :
   - Cliquez sur "Import" 
   - Importez le fichier `EduFlow_Environment.postman_environment.json`
   - Sélectionnez l'environnement "EduFlow Environment" dans le menu déroulant en haut à droite

## 🚀 Utilisation

### Étape 1 : Vérifier que les services sont démarrés

Vérifiez que tous les microservices sont en cours d'exécution :
- ✅ Discovery Service (port 8761)
- ✅ Config Server (port 8888)
- ✅ API Gateway (port 8080)
- ✅ Auth Service (port 8088)
- ✅ Formation Service
- ✅ Inscription Service
- ✅ Payment Service
- ✅ User Service

### Étape 2 : Créer un compte et se connecter

#### Option A : Créer un nouveau compte
1. Ouvrez le dossier **"🔐 Auth Service"**
2. Exécutez **"Register Admin"** pour créer un compte administrateur
3. Exécutez **"Register Student"** pour créer un compte étudiant

#### Option B : Utiliser un compte existant
1. Ouvrez le dossier **"🔐 Auth Service"**
2. Exécutez **"Login Admin"** pour vous connecter en tant qu'admin
   - Email: `admin@admin.com`
   - Password: `admin123`

**Important** : Le token JWT sera automatiquement sauvegardé dans la variable `{{jwt_token}}` !

### Étape 3 : Tester les endpoints

Une fois connecté, vous pouvez tester tous les autres endpoints :

#### 📚 Formations
- **Create Formation** : Créer une nouvelle formation (Admin uniquement)
- **Get All Formations** : Récupérer toutes les formations
- **Get Formation by ID** : Récupérer une formation spécifique
- **Update Formation** : Modifier une formation (Admin)
- **Delete Formation** : Supprimer une formation (Admin)

#### 📝 Inscriptions
- **Create Inscription** : S'inscrire à une formation
- **Get My Inscriptions** : Voir mes inscriptions
- **Get All Inscriptions** : Voir toutes les inscriptions (Admin)
- **Delete Inscription** : Annuler une inscription

#### 💳 Paiements
- **Create Payment** : Créer un paiement
- **Get All Payments** : Voir tous les paiements
- **Get Payment by ID** : Voir un paiement spécifique

#### 👥 Utilisateurs
- **Get All Users** : Voir tous les utilisateurs
- **Get User by ID** : Voir un utilisateur spécifique

## 🔑 Authentification automatique

La collection est configurée pour **sauvegarder automatiquement le token JWT** après connexion.

Lors de l'exécution de "Login Admin" ou "Login Student", le script de test extrait le token et le sauvegarde dans `{{jwt_token}}`.

Tous les autres endpoints utilisent automatiquement ce token dans l'en-tête Authorization.

## 📊 Variables disponibles

### Variables de Collection
- `{{base_url}}` : http://localhost:8080 (API Gateway)
- `{{jwt_token}}` : Token JWT (rempli automatiquement après login)
- `{{user_role}}` : Rôle de l'utilisateur connecté
- `{{user_email}}` : Email de l'utilisateur connecté

### Variables d'Environnement (si importé)
- `{{eureka_url}}` : http://localhost:8761
- `{{config_server_url}}` : http://localhost:8888
- `{{frontend_url}}` : http://localhost:4200
- `{{admin_email}}` : admin@admin.com
- `{{admin_password}}` : admin123
- `{{student_email}}` : etudiant@test.com
- `{{student_password}}` : etudiant123

## 🔄 Workflow recommandé

### Pour tester le système complet :

1. **Login Admin** → Sauvegarde automatique du token
2. **Create Formation** → Créer une formation de test
3. **Get All Formations** → Vérifier que la formation est créée
4. **Login Student** → Se connecter en tant qu'étudiant
5. **Get All Formations** → Voir les formations disponibles
6. **Create Inscription** → S'inscrire à une formation
7. **Get My Inscriptions** → Vérifier l'inscription
8. **Create Payment** → Effectuer un paiement

## 🐛 Dépannage

### Le token n'est pas sauvegardé
- Vérifiez que la réponse du login contient `data.token`
- Ouvrez la Console de Postman pour voir les logs

### Erreur 401 Unauthorized
- Reconnectez-vous (Login Admin/Student)
- Vérifiez que le token est bien présent dans les variables de collection

### Erreur 404 Not Found
- Vérifiez que l'API Gateway est démarré sur le port 8080
- Vérifiez que le service ciblé est enregistré dans Eureka

### Timeout
- Augmentez le timeout dans Postman : Settings → Request timeout
- Vérifiez que tous les services sont démarrés

## 📝 Notes importantes

- **Format des dates** : Les dates sont au format ISO-8601
- **IDs** : Les IDs commencent à 1 dans les bases de données H2
- **Rôles disponibles** : 
  - `ROLE_ADMIN` : Administrateur (accès complet)
  - `ROLE_USER` : Étudiant (accès limité)

## 🌐 URLs des services

- **Frontend Angular** : http://localhost:4200
- **API Gateway** : http://localhost:8080
- **Eureka Dashboard** : http://localhost:8761
- **Config Server** : http://localhost:8888
- **Auth Service** : http://localhost:8088
- **H2 Console (Auth DB)** : http://localhost:8088/h2-console

## 💡 Astuces

1. **Tests automatiques** : Les requêtes de login incluent des tests automatiques pour vérifier le statut de la réponse
2. **Organisation** : Les dossiers sont organisés par service avec des emojis pour une meilleure lisibilité
3. **Variables** : Utilisez les variables de collection pour faciliter les modifications d'URL

---

🎉 **Bonne API Testing !**
