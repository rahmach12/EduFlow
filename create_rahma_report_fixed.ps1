
$ErrorActionPreference = "Stop"

try {
    $word = New-Object -ComObject Word.Application
    $word.Visible = $true
    $doc = $word.Documents.Add()
    $selection = $word.Selection

    # Styles & Fonts standard setup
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
    $selection.TypeText("Plateforme de Gestion de Formation")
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
    $selection.TypeText("Pour le système EduFlow, nous avons modélisé les entités métiers réparties sur différents microservices. Les relations principales sont gérées par références logiques (ID) pour assurer un couplage faible, essentiel dans une architecture distribuée.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # Textual description of the diagram since ASCII art is tricky in Word via PS
    $selection.Font.Italic = $true
    $selection.TypeText("[Diagramme de Classes Conceptuel]")
    $selection.Font.Italic = $false
    $selection.TypeParagraph()
    $selection.TypeText("User (1) <----> (*) Inscription (*) ----> (1) Formation")
    $selection.TypeParagraph()
    $selection.TypeText("Inscription (1) <----> (1) Payment")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    $selection.TypeText("Description des Entités et Associations :")
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("• User (User-Service/Auth-Service) : ")
    $selection.Font.Bold = $false
    $selection.TypeText("Représente l'acteur du système (Étudiant ou Admin). C'est l'entité centrale pour l'authentification et l'identité.")
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("• Formation (Formation-Service) : ")
    $selection.Font.Bold = $false
    $selection.TypeText("Gère le catalogue des cours. Elle est référencée par son ID dans les inscriptions, garantissant que le service Formation reste maître de ses données.")
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("• Inscription (Inscription-Service) : ")
    $selection.Font.Bold = $false
    $selection.TypeText("Entité pivot liant un Étudiant à une Formation. Elle gère le cycle de vie de la demande (EN_ATTENTE, VALIDÉE, PAYÉE).")
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("• Payment (Payment-Service) : ")
    $selection.Font.Bold = $false
    $selection.TypeText("Gère les transactions financières. Chaque paiement est lié strictement à une inscription.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # --- 2. DTO ---
    $selection.Font.Size = 16
    $selection.Font.Bold = $true
    $selection.TypeText("2. Utilisation du Pattern DTO (Data Transfer Object)")
    $selection.TypeParagraph()
    
    $selection.Font.Size = 12
    $selection.Font.Bold = $false
    $selection.TypeText("Nous avons découplé la persistance (Entités JPA) de la couche de présentation (API REST) en utilisant systématiquement des DTOs.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("Avantages : ")
    $selection.Font.Bold = $false
    $selection.TypeText("Cela nous permet de ne pas exposer directement la structure de la base de données au client (Frontend Angular). Par exemple, l'entité User contient un mot de passe haché qui n'est jamais inclus dans le UserDTO.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # --- 3. FEIGN ---
    $selection.Font.Size = 16
    $selection.Font.Bold = $true
    $selection.TypeText("3. Communication Synchrone (Spring Cloud OpenFeign)")
    $selection.TypeParagraph()
    
    $selection.Font.Size = 12
    $selection.Font.Bold = $false
    $selection.TypeText("Pour certaines opérations critiques nécessitant une cohérence immédiate, nous utilisons une communication synchrone.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("Cas d'usage - Validation d'Inscription : ")
    $selection.Font.Bold = $false
    $selection.TypeText("Lorsqu'un étudiant demande une inscription (Inscription-Service), nous devons impérativement vérifier que la Formation demandée (Formation-Service) existe.")
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("Implémentation : ")
    $selection.Font.Bold = $false
    $selection.TypeText("Nous avons défini une interface 'FormationClient' annotée avec @FeignClient. Cette interface agit comme un proxy RESt. Si le service Formation renvoie une 404, l'inscription est refusée, empêchant toute incohérence de données.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # --- 4. SECURITE ---
    $selection.Font.Size = 16
    $selection.Font.Bold = $true
    $selection.TypeText("4. Stratégie de Sécurité (Gateway & JWT)")
    $selection.TypeParagraph()
    
    $selection.Font.Size = 12
    $selection.Font.Bold = $false
    $selection.TypeText("La sécurité est centralisée pour simplifier la gestion des accès et réduire la charge sur chaque microservice.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    $selection.Font.Bold = $true
    $selection.TypeText("Architecture de Sécurité :")
    $selection.Font.Bold = $false
    $selection.TypeParagraph()
    $selection.TypeText("• Auth-Service : Responsable de la vérification des identifiants et de la génération des tokens JWT (JSON Web Tokens).")
    $selection.TypeParagraph()
    $selection.TypeText("• API Gateway : Point d'entrée unique. Il intercepte toutes les requêtes entrantes. Un 'AuthenticationFilter' valide la signature du token JWT avant de laisser passer la requête.")
    $selection.TypeParagraph()
    
    # --- 5. CONCLUSION ---
    $selection.Font.Size = 16
    $selection.Font.Bold = $true
    $selection.TypeText("5. Conclusion et Perspectives")
    $selection.TypeParagraph()
    
    $selection.Font.Size = 12
    $selection.Font.Bold = $false
    $selection.TypeText("Ce projet nous a permis de mettre en œuvre une architecture microservices complète, respectant les principes de séparation des responsabilités. La combinaison de Spring Boot pour le backend et Angular pour le frontend offre une solution moderne, maintenable et scalable pour la gestion de la formation.")
    
    # Save
    $path = "C:\Users\MSI\Desktop\Rahma_Chriha_Rapport_EduFlow.docx"
    $doc.SaveAs([ref]$path)
    Write-Host "Rapport généré avec succès !"

}
catch {
    Write-Error "Erreur lors de la génération du rapport : $($_.Exception.Message)"
}
