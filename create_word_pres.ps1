
$ErrorActionPreference = "Stop"

try {
    $word = New-Object -ComObject Word.Application
    $word.Visible = $true
    $doc = $word.Documents.Add()
    $selection = $word.Selection

    # Constants
    $wdStory = 6
    
    # Colors 
    $blueColor = 12611584 
    
    # --- TITLE ---
    $selection.Style = -63 # wdStyleTitle
    $selection.Font.Name = "Segoe UI"
    $selection.Font.Size = 28
    $selection.Font.Color = -16777216
    $selection.TypeText("EduFlow")
    $selection.TypeParagraph()
    
    $selection.Style = -75 # wdStyleSubtitle
    $selection.Font.Size = 14
    $selection.Font.Italic = $true
    $selection.Font.Color = 8421504
    $selection.TypeText("Plateforme de Gestion de Formation Cloud-Native")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # --- 1. INTRO ---
    $selection.Style = -2 # wdStyleHeading1
    $selection.Font.Name = "Segoe UI"
    $selection.Font.Color = 12611584
    $selection.TypeText("1. Vision & Mission")
    $selection.TypeParagraph()
    
    $selection.Style = -1 # wdStyleNormal
    $selection.Font.Size = 11
    $selection.TypeText("EduFlow modernise l'experience universitaire en connectant etudiants, enseignants et administrateurs via une architecture Microservices robuste et scalable. Notre objectif est de simplifier l'acces au savoir grace a une interface premium.")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # --- 2. ARCH ---
    $selection.Style = -2 
    $selection.Font.Color = 12611584
    $selection.TypeText("2. Architecture Technique")
    $selection.TypeParagraph()
    
    $selection.Style = -1
    $selection.TypeText("Une architecture distribuee, resiliente et securisee :")
    $selection.TypeParagraph()
    
    # Bullets
    $selection.Range.ListFormat.ApplyListTemplate($word.ListGalleries.Item(1).ListTemplates.Item(1))
    $selection.TypeText("Discovery Service (Eureka) : Annuaire dynamique des services")
    $selection.TypeParagraph()
    $selection.TypeText("API Gateway : Point d'entree unique et securise")
    $selection.TypeParagraph()
    $selection.TypeText("Auth Service : Gestion centralisee des identites (JWT)")
    $selection.TypeParagraph()
    $selection.TypeText("Business Microservices : Formation, Inscription, Payment, User")
    $selection.Range.ListFormat.RemoveNumbers()
    $selection.TypeParagraph()
    
    # --- 3. FEATURES ---
    $selection.Style = -2 
    $selection.Font.Color = 12611584
    $selection.TypeText("3. Fonctionnalites & UX")
    $selection.TypeParagraph()
    
    $selection.Style = -3 # Heading 2
    $selection.TypeText("Pour les Etudiants")
    $selection.TypeParagraph()
    $selection.Style = -1
    $selection.TypeText("- Catalogue immersif temps reel")
    $selection.TypeParagraph()
    $selection.TypeText("- Inscription fluide et Paiement integre")
    $selection.TypeParagraph()
    
    $selection.Style = -3 
    $selection.TypeText("Pour les Administrateurs")
    $selection.TypeParagraph()
    $selection.Style = -1
    $selection.TypeText("- Dashboard Analytique (KPIs, Graphiques)")
    $selection.TypeParagraph()
    $selection.TypeText("- Gestion CRUD complete et supervision")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # --- 4. STACK ---
    $selection.Style = -2
    $selection.Font.Color = 12611584
    $selection.TypeText("4. Stack Technologique")
    $selection.TypeParagraph()
    
    $tableRange = $selection.Range
    $table = $doc.Tables.Add($tableRange, 5, 2)
    $table.Borders.Enable = $true
    
    $table.Cell(1, 1).Range.Text = "Backend"
    $table.Cell(1, 2).Range.Text = "Java 17, Spring Boot 2.7, Spring Cloud"
    
    $table.Cell(2, 1).Range.Text = "Frontend"
    $table.Cell(2, 2).Range.Text = "Angular 16, TypeScript, Modern CSS"
    
    $table.Cell(3, 1).Range.Text = "Data"
    $table.Cell(3, 2).Range.Text = "MySQL, H2 Database, Hibernate"
    
    $table.Cell(4, 1).Range.Text = "Securite"
    $table.Cell(4, 2).Range.Text = "Spring Security, JWT (Stateless)"
    
    $table.Cell(5, 1).Range.Text = "DevOps"
    $table.Cell(5, 2).Range.Text = "Docker, REST Client (Postman)"
    
    $selection.EndKey($wdStory)
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    # --- FOOTER ---
    $selection.ParagraphFormat.Alignment = 1 # Center
    $selection.Font.Italic = $true
    $selection.Font.Size = 12
    $selection.Font.Color = 8421504
    $selection.TypeText("EduFlow - Ready for the Future of Education.")
    
    # Save
    $path = "C:\Users\MSI\Desktop\PRESENTATION_EDUFLOW_MODERNE.docx"
    $doc.SaveAs([ref]$path)
    Write-Host "Word Document Created and Open."

}
catch {
    Write-Error "Failed: $($_.Exception.Message)"
}
