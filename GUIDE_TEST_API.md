# Guide Statistique & Test des API EduFlow

Ce document détaille les étapes pour tester les API du backend EduFlow via PowerShell une fois les tables peuplées.

Le point d'entrée unique est l'API Gateway : `http://localhost:8080/api`

## 1. Authentification (Récupération du Token)

Avant toute requête, vous devez récupérer un token JWT.

### Script PowerShell de Connexion
Copiez-collez ce bloc dans votre terminal PowerShell pour vous connecter et sauvegarder le token.

```powershell
# 1. Définir les identifiants (Admin par défaut)
$body = @{
    email = "admin@admin.com"
    password = "admin123"
} | ConvertTo-Json

# 2. Appel Login
$response = Invoke-RestMethod -Uri "http://localhost:8080/api/auth/login" -Method Post -Body $body -ContentType "application/json"

# 3. Sauvegarder le token
$token = $response.data.token
Write-Host "Token récupéré avec succès !" -ForegroundColor Green
Write-Host "Token: $token"
```

---

## 2. Service Formation

### lister toutes les formations
```powershell
Invoke-RestMethod -Uri "http://localhost:8080/api/formations" `
    -Method Get `
    -Headers @{ Authorization = "Bearer $token" }
```

### Créer une nouvelle formation (Admin)
```powershell
$formation = @{
    titre = "Master DevOps Avancé"
    dureeHeures = 120
    prix = 1500.00
    description = "Formation complète sur Docker et Kubernetes"
    categorieId = 1
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8080/api/formations" `
    -Method Post `
    -Body $formation `
    -ContentType "application/json" `
    -Headers @{ Authorization = "Bearer $token" }
```

---

## 3. Service Inscription

### Lister vos inscriptions
```powershell
Invoke-RestMethod -Uri "http://localhost:8080/api/inscriptions" `
    -Method Get `
    -Headers @{ Authorization = "Bearer $token" }
```

### S'inscrire à une formation
Remplacez `1` par l'ID de la formation souhaitée.
```powershell
$inscription = @{
    formationId = 1
    # l'ID étudiant est récupéré automatiquement via le token/gateway
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8080/api/inscriptions" `
    -Method Post `
    -Body $inscription `
    -ContentType "application/json" `
    -Headers @{ Authorization = "Bearer $token" }
```

---

## 4. Service Paiement

### Effectuer un paiement
Remplacez `1` par l'ID de l'inscription à payer.

```powershell
$paiement = @{
    inscriptionId = 1
    montant = 1500.00
    moyenPaiement = "CARTE_BANCAIRE"
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8080/api/payments" `
    -Method Post `
    -Body $paiement `
    -ContentType "application/json" `
    -Headers @{ Authorization = "Bearer $token" }
```

### Historique des paiements
```powershell
Invoke-RestMethod -Uri "http://localhost:8080/api/payments" `
    -Method Get `
    -Headers @{ Authorization = "Bearer $token" }
```

---

## Résumé des Codes HTTP Fréquents

| Code | Signification |
|------|----------------|
| **200** | Succès (OK) |
| **201** | Créé avec succès (Created) |
| **401** | Non autorisé (Token invalide ou manquant) |
| **403** | Accès interdit (Rôle insuffisant) |
| **404** | Ressource non trouvée |
| **500** | Erreur serveur (Vérifiez les logs des microservices) |
