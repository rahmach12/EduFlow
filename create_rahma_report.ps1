
$ErrorActionPreference = "Stop"

try {
    $word = New-Object -ComObject Word.Application
    $word.Visible = $true
    $doc = $word.Documents.Add()
    $selection = $word.Selection

    # Styles & Fonts
    $selection.Font.Name = "Times New Roman"
    $selection.Font.Size = 12
    
    # --- HEADER / TITRE ---
    $selection.ParagraphFormat.Alignment = 1 # Center
    $selection.Font.Size = 16
    $selection.Font.Bold = $true
    $selection.TypeText("École Pluridisciplinaire Internationale de Sousse")
    $selection.TypeParagraph()
    $selection.TypeText("Département Informatique")
    $selection.TypeParagraph()
    $selection.TypeText("Année Universitaire 2025/2026")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    $selection.Font.Size = 22
    $selection.TypeText("Rapport de Projet Architecture Microservices")
    $selection.TypeParagraph()
    $selection.Font.Size = 18
    $selection.TypeText("Plateforme de Gestion de Formation EduFlow")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    $selection.Font.Size = 14
    $selection.TypeText("Réalisé par : Rahma Chriha")
    $selection.TypeParagraph()
    $selection.TypeText("Groupe : 5ème GL")
    $selection.TypeParagraph()
    
    # Page Break
    $selection.InsertBreak(7) # wdPageBreak
    
    # --- 1. MODELISATION ---
    $selection.ParagraphFormat.Alignment = 0 # Left
    $selection.Font.Size = 16
    $selection.Font.Bold = $true
    $selection.TypeText("1. Modélisation des Entités (Diagramme de Classes)")
    $selection.TypeParagraph()
    
    $selection.Font.Size = 12
    $selection.Font.Bold = $false
    $selection.TypeText("Pour le système EduFlow, nous avons modélisé les entités métiers réparties sur cinq microservices distincts. Les relations sont gérées par références logiques (IDs) pour assurer un couplage faible propre à l'architecture distribuée.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # Diagram ASCII (Simulated via Monospace font or pre-formatted text concept)
    $selection.Font.Name = "Courier New"
    $selection.Font.Size = 10
    $textDiag = "
 ┌───────────────┐          ┌───────────────┐
 │   Etudiant    │          │  Inscription  │
 │ (User-Service)│          │ (Insc-Service)│
 ├───────────────┤          ├───────────────┤
 │ - id: Long    │ 1      * │ - id: Long    │
 │ - email       │◄---------│ - etudiantId  │
 │ - name        │(Ref ID)  │ - formationId │
 │ - role        │          │ - date        │
 └───────────────┘          └───┬───────────┘
                                │ *
                                │(Ref ID)
                                ▼ 1
                            ┌───────────────┐
                            │   Formation   │
                            │ (Form-Service)│
                            ├───────────────┤
                            │ - id: Long    │
                            │ - titre       │
                            │ - duree       │
                            └───────────────┘
"
    $selection.TypeText($textDiag)
    $selection.TypeParagraph()
    
    $selection.Font.Name = "Times New Roman"
    $selection.Font.Size = 12
    $selection.TypeText("Description des Entités et Associations :")
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("• User (User-Service) : ")
    $selection.Font.Bold = $false
    $selection.TypeText("Représente l'étudiant ou l'administrateur. C'est l'entité centrale pour l'identité.")
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("• Formation (Formation-Service) : ")
    $selection.Font.Bold = $false
    $selection.TypeText("Gère le catalogue des cours. Elle est référencée par son ID dans les inscriptions.")
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("• Inscription (Inscription-Service) : ")
    $selection.Font.Bold = $false
    $selection.TypeText("Entité pivot liant un Étudiant à une Formation. Elle gère le cycle de vie (EN_ATTENTE, VALIDÉE).")
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("• Payment (Payment-Service) : ")
    $selection.Font.Bold = $false
    $selection.TypeText("Historique des transactions financières liées à une inscription.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # --- 2. DTO ---
    $selection.Font.Size = 16
    $selection.Font.Bold = $true
    $selection.TypeText("2. Utilisation du Pattern DTO")
    $selection.TypeParagraph()
    
    $selection.Font.Size = 12
    $selection.Font.Bold = $false
    $selection.TypeText("Nous avons découplé la persistance (Entités JPA) de l'exposition API en utilisant systématiquement des DTOs.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("Exemple (FormationDTO) : ")
    $selection.Font.Bold = $false
    $selection.TypeText("L'entité interne peut contenir des champs techniques (audit, version) qui ne sont pas exposés. Le DTO ne contient que les données utiles au frontend.")
    $selection.TypeParagraph()
    $selection.Font.Italic = $true
    $selection.TypeText("FormationController -> Reçoit DTO -> Service (Mapper Entity) -> Repository")
    $selection.Font.Italic = $false
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # --- 3. FEIGN ---
    $selection.Font.Size = 16
    $selection.Font.Bold = $true
    $selection.TypeText("3. Communication Synchrone (OpenFeign)")
    $selection.TypeParagraph()
    
    $selection.Font.Size = 12
    $selection.Font.Bold = $false
    $selection.TypeText("Pour garantir l'intégrité des données lors d'une inscription, nous utilisons OpenFeign.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("Contexte : ")
    $selection.Font.Bold = $false
    $selection.TypeText("Lorsqu'un étudiant s'inscrit (Inscription-Service), nous devons valider que la Formation (Formation-Service) existe réellement.")
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("Implémentation : ")
    $selection.Font.Bold = $false
    $selection.TypeText("L'interface 'FormationClient' annotée avec @FeignClient permet d'appeler de manière transparente l'API REST du service Formation. Si la formation n'est pas trouvée (404), l'inscription est bloquée, empêchant les données incohérentes.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # --- 4. SECU ---
    $selection.Font.Size = 16
    $selection.Font.Bold = $true
    $selection.TypeText("4. Stratégie de Sécurité (JWT & Gateway)")
    $selection.TypeParagraph()
    
    $selection.Font.Size = 12
    $selection.Font.Bold = $false
    $selection.TypeText("La sécurité est centralisée via une API Gateway et un Auth-Service dédié.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("Architecture :")
    $selection.Font.Bold = $false
    $selection.TypeParagraph()
    $selection.TypeText("1. Auth-Service : Vérifie les UserCredential et génère un Token JWT signé qui contient le rôle (ETUDIANT ou ADMIN).")
    $selection.TypeParagraph()
    $selection.TypeText("2. API Gateway : Intercepte toutes les requêtes via un 'AuthenticationFilter'. Elle valide la signature du token avant de router la requête vers les microservices métiers.")
    $selection.TypeParagraph()
    $selection.TypeText("3. Stateless : Les microservices internes n'ont pas besoin de gérer de session, ils font confiance au Gateway.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # --- 5. FRONTEND ---
    $selection.Font.Size = 16
    $selection.Font.Bold = $true
    $selection.TypeText("5. Frontend Angular")
    $selection.TypeParagraph()
    
    $selection.Font.Size = 12
    $selection.Font.Bold = $false
    $selection.TypeText("L'interface utilisateur a été conçue avec Angular 16 en suivant une approche par composants.")
    $selection.TypeParagraph()
    $selection.TypeText("- Utilisation des 'Guards' pour protéger les routes Admin.")
    $selection.TypeParagraph()
    $selection.TypeText("- Intercepteurs HTTP pour injecter automatiquement le token JWT dans chaque requête.")
    $selection.TypeParagraph()
    $selection.TypeText("- Design Responsive et moderne pour une meilleure expérience utilisateur.")
    
    
    # Save
    $path = "C:\Users\MSI\Desktop\Rahma_Chriha_Rapport_EduFlow.docx"
    $doc.SaveAs([ref]$path)
    Write-Host "Rapport créé sur le Bureau !"

}
catch {
    Write-Error "Erreur : $($_.Exception.Message)"
}
