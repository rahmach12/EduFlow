
🚀 EDUFLOW - GUIDE DE DÉMO RAPIDE

1. Sur votre Bureau, faites un clic droit sur "LANCER_DEMO_EDUFLOW.ps1" -> "Exécuter avec PowerShell".
   OU double-cliquez sur "DEMARRER_PROJET.bat".
   
2. Le script va :
   - Arrêter les anciens services.
   - Lancer les 8 microservices Backend (cela prend ~1-2 min).
   - Lancer le Frontend Angular automatiquement.
   - Remplir la base de données avec des données de test (Admin et Étudiant).

3. Accès Application :
   - URL : http://localhost:4200
   - Admin : admin@admin.com / admin123
   - Étudiant : etudiant@test.com / etudiant123

4. Postman :
   - Importez le fichier "EduFlow_Master_Demo.json" (sur votre Bureau).
   - Toutes les routes passent par le Port 8080 (Gateway).
   - Utilisez la requête "Login" pour récupérer le Token automatiquement.

5. Arrêt :
   - Exécutez "STOP_DEMO_EDUFLOW.ps1" pour tout couper proprement.

Bonne démo !
