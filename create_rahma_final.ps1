
$ErrorActionPreference = "Stop"

try {
    $word = New-Object -ComObject Word.Application
    $word.Visible = $true
    $doc = $word.Documents.Add()
    $selection = $word.Selection

    function Write-Title($text) {
        $selection.ParagraphFormat.Alignment = 1
        $selection.Font.Size = 16
        $selection.Font.Bold = 1
        $selection.TypeText($text)
        $selection.TypeParagraph()
    }
    
    function Write-Heading1($text) {
        $selection.ParagraphFormat.Alignment = 0
        $selection.Font.Size = 14
        $selection.Font.Bold = 1
        $selection.Font.Color = -16777216
        $selection.TypeParagraph()
        $selection.TypeText($text)
        $selection.TypeParagraph()
    }

    function Write-Normal($text) {
        $selection.ParagraphFormat.Alignment = 0
        $selection.Font.Size = 12
        $selection.Font.Bold = 0
        $selection.TypeText($text)
        $selection.TypeParagraph()
    }

    # Header
    Write-Title "Ecole Pluridisciplinaire Internationale de Sousse"
    Write-Title "Departement Informatique"
    Write-Title "Annee Universitaire 2025/2026"
    $selection.TypeParagraph()
    Write-Title "RAPPORT DE PROJET"
    Write-Title "Architecture Microservices - EduFlow"
    $selection.TypeParagraph()
    Write-Normal "Realise par : Rahma Chriha"
    Write-Normal "Groupe : 5eme GL"
    $selection.InsertBreak(7)

    # Content
    Write-Heading1 "1. Modelisation des Entites"
    Write-Normal "Pour le systeme EduFlow, nous avons modelise les entites metiers reparties sur differents microservices :"
    Write-Normal "- User (User-Service) : Acteur principal (Etudiant/Admin)."
    Write-Normal "- Formation (Formation-Service) : Catalogue des cours."
    Write-Normal "- Inscription (Inscription-Service) : Lien entre User et Formation."
    Write-Normal "- Payment (Payment-Service) : Gestion des transactions."

    Write-Heading1 "2. Pattern DTO"
    Write-Normal "Nous utilisons des DTOs (Data Transfer Objects) pour decoupler les entites JPA des APIs REST. Cela securise les donnees (ex: mot de passe non expose) et permet de controler le format JSON renvoye au frontend."

    Write-Heading1 "3. Communication Inter-Services"
    Write-Normal "Nous utilisons Spring Cloud OpenFeign pour la communication synchrone. Par exemple, lors d'une inscription, le service Inscription verifie l'existence de la formation via un appel REST au service Formation. Si la formation n'existe pas, l'inscription est refusee (CohÃ©rence des donnees)."

    Write-Heading1 "4. Securite Centralisee"
    Write-Normal "L'architecture repose sur :"
    Write-Normal "- Auth-Service : Generation de tokens JWT."
    Write-Normal "- API Gateway : Validation des tokens via un filtre personnalise avant de router les requetes vers les microservices prives."

    Write-Heading1 "5. Conclusion"
    Write-Normal "Ce projet illustre une architecture moderne basee sur Spring Boot et Angular, mettant en oeuvre les best practices des microservices (Gateway, Discovery, Config Server, Feign, Security)."

    # Save
    $path = "C:\Users\MSI\Desktop\Rahma_Chriha_Rapport_EduFlow.docx"
    $doc.SaveAs([ref]$path)
    Write-Host "Rapport genere sur le Bureau."

}
catch {
    Write-Error "Erreur: $($_.Exception.Message)"
}
