
# 🎨 GUIDE DÉMO FRONTEND (Angular)

## 1. Lancement
- Le frontend démarre sur : **http://localhost:4200**
- *(Il est en train de se lancer dans le terminal, attendez qu'il affiche "Compiled successfully")*

## 2. Scénario Étudiant (L'expérience Client)
Connectez-vous avec :
- **Email** : `etudiant@test.com`
- **Password** : `etudiant123`

**À montrer :**
1.  **Le Dashboard** : Montrez la liste des formations disponibles (celles qu'on a créées : Java, Angular, etc.).
2.  **Inscription** : 
    *   Cliquez sur le bouton **"S'inscrire"** d'une formation (ex: "DevOps").
    *   Montrez la notification de succès.
3.  **Paiement** :
    *   Allez dans l'onglet **"Mes Inscriptions"**.
    *   Montrez que le statut est "EN_ATTENTE".
    *   Cliquez sur le bouton **"Payer"** (Entrez un montant fictif si demandé).
    *   Montrez que le statut passe à **"PAYÉ"** (vert).

## 3. Scénario Admin (La Gestion)
Déconnectez-vous et reconnectez-vous avec :
- **Email** : `admin@admin.com`
- **Password** : `admin123`

**À montrer :**
1.  **Gestion des Formations** :
    *   Ajoutez une nouvelle formation via le formulaire (ex: "Introduction to AI").
    *   Vérifiez qu'elle apparaît bien dans la liste.
    *   Modifiez ou Supprimez une formation pour montrer que le CRUD fonctionne.
2.  **Vue Globale** :
    *   Montrez la liste de tous les utilisateurs ou inscriptions si vous avez codé ces pages.
    
---
**💡 Astuce** : Si le frontend ne répond pas, vérifiez que le backend (port 8080) est toujours actif.
