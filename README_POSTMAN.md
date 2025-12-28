# 🚀 Quick Start - Test Backend EduFlow avec Postman

## ✅ Étapes Rapides

### 1. Importer dans Postman

Sur votre bureau, vous trouverez :
- ✅ `EduFlow_API_Collection.postman_collection.json`
- ✅ `EduFlow_Environment.postman_environment.json`
- ✅ `GUIDE_POSTMAN.md` (guide complet)

**Dans Postman** :
1. Cliquez sur **Import**
2. Glissez-déposez les deux fichiers .json
3. C'est tout ! 🎉

### 2. Test Backend - 5 Minutes

#### Étape 1 : Login Admin
```
1. Ouvrez "🔐 Auth Service" → "Login Admin"
2. Cliquez sur "Send"
3. ✅ Le token JWT est sauvegardé automatiquement !
```

#### Étape 2 : Créer une Formation
```
1. Ouvrez "📚 Formation Service" → "Create Formation"
2. Cliquez sur "Send"
3. ✅ Formation créée !
```

#### Étape 3 : Voir les Formations
```
1. Ouvrez "📚 Formation Service" → "Get All Formations"
2. Cliquez sur "Send"
3. ✅ Vous voyez votre formation !
```

## 📊 État des Services Backend

Tous les services sont déjà LANCÉS :

| Service | Port | Status |
|---------|------|--------|
| API Gateway | 8080 | ✅ Running |
| Discovery (Eureka) | 8761 | ✅ Running |
| Config Server | 8888 | ✅ Running |
| Auth Service | 8088 | ✅ Running |
| Formation Service | - | ✅ Running |
| Inscription Service | - | ✅ Running |
| Payment Service | - | ✅ Running |
| User Service | - | ✅ Running |

## 🔑 Identifiants de Test

### Admin
- Email: `admin@admin.com`
- Password: `admin123`

### Étudiant
- Email: `etudiant@test.com`
- Password: `etudiant123`

## 📝 Scénario de Test Complet

### Workflow Admin

1. **Login Admin**
   ```
   POST /auth-service/auth/login
   Body: { "email": "admin@admin.com", "password": "admin123" }
   ```

2. **Créer une Formation**
   ```
   POST /formation-service/formations
   Body: {
     "titre": "Spring Boot Avancé",
     "description": "Formation complète",
     "duree": 40
   }
   ```

3. **Voir toutes les Formations**
   ```
   GET /formation-service/formations
   ```

### Workflow Étudiant

1. **Login Student**
   ```
   POST /auth-service/auth/login
   Body: { "email": "etudiant@test.com", "password": "etudiant123" }
   ```

2. **Voir les Formations disponibles**
   ```
   GET /formation-service/formations
   ```

3. **S'inscrire à une Formation**
   ```
   POST /inscription-service/inscriptions
   Body: { "formationId": 1 }
   ```

4. **Voir mes Inscriptions**
   ```
   GET /inscription-service/inscriptions/my
   ```

## 🌐 URLs Importantes

- **API Gateway** : http://localhost:8080
- **Frontend** : http://localhost:4200
- **Eureka** : http://localhost:8761
- **H2 Console** : http://localhost:8088/h2-console

## 💡 Tips

✅ **Le token est automatique** : Après login, le JWT est sauvegardé automatiquement dans `{{jwt_token}}`

✅ **Tous les endpoints utilisent le token** : Pas besoin de copier/coller le token manuellement !

✅ **Variables disponibles** :
- `{{base_url}}` = http://localhost:8080
- `{{jwt_token}}` = Auto-rempli après login
- `{{user_role}}` = Rôle de l'utilisateur connecté

## 🐛 Problème ?

### Token expiré ?
→ Relancez "Login Admin" ou "Login Student"

### 401 Unauthorized ?
→ Vérifiez que vous êtes bien connecté

### 404 Not Found ?
→ Vérifiez que le service est démarré (ils le sont tous !)

---

📖 **Pour plus de détails** : Consultez `GUIDE_POSTMAN.md`

🎯 **Bonne API Testing !**
