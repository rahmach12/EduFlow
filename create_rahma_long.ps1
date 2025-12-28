
$ErrorActionPreference = "Stop"

try {
    $word = New-Object -ComObject Word.Application
    $word.Visible = $true
    $doc = $word.Documents.Add()
    $selection = $word.Selection

    # --- HELPER FUNCTIONS ---
    function Write-Title($text) {
        $selection.ParagraphFormat.Alignment = 1 # Center
        $selection.Font.Name = "Arial"
        $selection.Font.Size = 24
        $selection.Font.Bold = 1
        $selection.Font.Color = -16777216 # Black
        $selection.TypeText($text)
        $selection.TypeParagraph()
    }
    
    function Write-Subtitle($text) {
        $selection.ParagraphFormat.Alignment = 1
        $selection.Font.Size = 16
        $selection.Font.Bold = 0
        $selection.Font.Italic = 1
        $selection.TypeText($text)
        $selection.TypeParagraph()
    }

    function Write-Heading1($text) {
        $selection.TypeParagraph()
        $selection.ParagraphFormat.Alignment = 0 # Left
        $selection.Font.Name = "Arial"
        $selection.Font.Size = 16
        $selection.Font.Bold = 1
        $selection.Font.Color = 12611584 # Blue style
        $selection.TypeText($text)
        $selection.TypeParagraph()
        $selection.TypeParagraph()
    }

    function Write-Heading2($text) {
        $selection.ParagraphFormat.Alignment = 0
        $selection.Font.Name = "Arial"
        $selection.Font.Size = 14
        $selection.Font.Bold = 1
        $selection.Font.Color = 0 # Black
        $selection.TypeText($text)
        $selection.TypeParagraph()
    }

    function Write-Text($text) {
        $selection.ParagraphFormat.Alignment = 3 # Justify
        $selection.Font.Name = "Times New Roman"
        $selection.Font.Size = 12
        $selection.Font.Bold = 0
        $selection.Font.Color = 0
        $selection.TypeText($text)
        $selection.TypeParagraph()
        $selection.TypeParagraph()
    }
    
    function Insert-PageBreak() {
        $selection.InsertBreak(7)
    }

    # --- COVER PAGE ---
    Write-Title "ECOLE PLURIDISCIPLINAIRE INTERNATIONALE"
    Write-Title "DE SOUSSE"
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    Write-Subtitle "Département de Génie Informatique"
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    $selection.Font.Size = 28
    $selection.Font.Bold = 1
    Write-Title "RAPPORT DE PROJET"
    Write-Title "Architecture Microservices"
    $selection.TypeParagraph()
    $selection.Font.Size = 20
    Write-Title "Plateforme EduFlow"
    
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    
    $selection.ParagraphFormat.Alignment = 2 # Right
    $selection.Font.Size = 14
    $selection.TypeText("Réalisé par :")
    $selection.TypeParagraph()
    $selection.Font.Bold = 1
    $selection.TypeText("Rahma CHRIHA")
    $selection.TypeParagraph()
    $selection.Font.Bold = 0
    $selection.TypeText("Groupe : 5ème GL")
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    $selection.TypeText("Encadré par :")
    $selection.TypeParagraph()
    $selection.Font.Bold = 1
    $selection.TypeText("M. L'Enseignant")
    $selection.TypeParagraph()
    
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    $selection.ParagraphFormat.Alignment = 1
    $selection.TypeText("Année Universitaire : 2025 - 2026")
    
    Insert-PageBreak

    # --- TABLE OF CONTENTS (Placeholder text mostly) ---
    Write-Heading1 "Table des Matières"
    # Note: Generating a real dynamic TOC via script is complex, putting manual summary
    Write-Text "1. Introduction Générale .................................................................... 3"
    Write-Text "2. Étude Préalable et Problématique .................................................... 4"
    Write-Text "3. Architecture Logicielle et Choix Techniques ................................. 5"
    Write-Text "4. Conception Détaillée (Backend) ........................................................ 7"
    Write-Text "5. Sécurité et Gestion des Identités .................................................... 9"
    Write-Text "6. Développement Frontend (Angular) ............................................... 11"
    Write-Text "7. Déploiement et Conteneurisation (Docker) ................................... 13"
    Write-Text "8. Conclusion et Perspectives ............................................................... 14"
    
    Insert-PageBreak

    # --- CHAP 1: INTRO ---
    Write-Heading1 "Chapitre 1 : Introduction Générale"
    Write-Text "L'évolution rapide des technologies de l'information a transformé radicalement le paysage de l'enseignement supérieur. Les établissements universitaires font face à une demande croissante pour des systèmes de gestion plus flexibles, plus robustes et capables de s'adapter à des charges de travail variables. Les architectures monolithiques traditionnelles, bien que fonctionnelles, montrent rapidement leurs limites en termes de scalabilité et de maintenabilité."
    Write-Text "C'est dans ce contexte que s'inscrit le projet 'EduFlow'. Il s'agit d'une plateforme de gestion de formation universitaire nouvelle génération, conçue pour répondre aux défis modernes de l'éducation numérique. Ce projet vise à offrir une interface unifiée pour les étudiants, les enseignants et l'administration, facilitant ainsi les processus d'inscription, de suivi pédagogique et de gestion administrative."
    Write-Text "L'objectif principal de ce rapport est de détailler le processus de conception et de réalisation de cette plateforme. Nous adopterons une approche basée sur les microservices, une architecture qui favorise le découpage d'une application complexe en petits services autonomes communiquant entre eux. Ce choix architectural permet non seulement une meilleure gestion de la complexité, mais assure également une résilience accrue du système global."
    Write-Text "Dans les chapitres suivants, nous détaillerons d'abord l'analyse des besoins, puis nous plongerons dans les choix techniques (Spring Boot, Angular, Docker). Nous expliquerons ensuite la modélisation des données, l'implémentation de la sécurité via JWT, et enfin la stratégie de déploiement."
    
    Insert-PageBreak

    # --- CHAP 2: ETUDE ---
    Write-Heading1 "Chapitre 2 : Étude Préalable et Problématique"
    Write-Heading2 "2.1. Contexte du Projet"
    Write-Text "L'École Pluridisciplinaire Internationale de Sousse souhaite moderniser son système d'information. Le système actuel souffre de rigidité : une modification dans le module de paiement entraîne souvent des régressions dans le module d'inscription. De plus, lors des périodes de forte affluence (rentrée universitaire), le serveur unique sature, rendant l'application indisponible."
    
    Write-Heading2 "2.2. Identification des Besoins"
    Write-Text "Après analyse, nous avons identifié les besoins fonctionnels suivants :"
    Write-Text "- Gestion des Utilisateurs : Inscription, authentification sécurisée, gestion des rôles (Admin, Étudiant)."
    Write-Text "- Catalogue de Formation : Création, modification, consultation et suppression des cours."
    Write-Text "- Gestion des Inscriptions : Workflow de demande d'inscription et validation."
    Write-Text "- Paiements : Intégration d'un module de paiement pour les frais de scolarité."
    Write-Text "- Dashboard : Vue synthétique pour l'administration (statistiques)."
    
    Write-Heading2 "2.3. Contraintes Non-Fonctionnelles"
    Write-Text "- Scalabilité : Le système doit pouvoir monter en charge horizontalement."
    Write-Text "- Disponibilité : Une panne sur le service de Notification ne doit pas bloquer les Inscriptions."
    Write-Text "- Sécurité : Les données personnelles et financières doivent être protégées (RGPD)."

    Insert-PageBreak

    # --- CHAP 3: ARCHITECTURE ---
    Write-Heading1 "Chapitre 3 : Architecture Logicielle"
    Write-Text "Pour répondre aux contraintes identifiées, nous avons opté pour une architecture Microservices orchestrée par l'écosystème Spring Cloud."
    
    Write-Heading2 "3.1. Composants de l'Infrastructure"
    Write-Text "1. Discovery Service (Eureka) : C'est l'annuaire du système. Chaque microservice s'y enregistre au démarrage. Cela permet aux services de se localiser dynamiquement sans connaître les adresses IP physiques des autres."
    Write-Text "2. API Gateway (Spring Cloud Gateway) : C'est le portier unique. Il reçoit toutes les requêtes externes et les route vers les services appropriés. Il gère également les préoccupations transversales comme la sécurité (vérification du token), le rate limiting et le logging."
    Write-Text "3. Config Server : Il externalise la configuration de tous les microservices dans un dépôt Git centralisé, permettant de modifier la configuration sans redémarrer/recompiler les services."
    
    Write-Heading2 "3.2. Services Métiers"
    Write-Text "Nous avons découpé le domaine métier en plusieurs services autonomes :"
    Write-Text "- Auth-Service : Responsable exclusivement de la délivrance des tokens JWT."
    Write-Text "- User-Service : Gère les profils utilisateurs et leurs informations étendues."
    Write-Text "- Formation-Service : Gère le catalogue des cours."
    Write-Text "- Inscription-Service : Gère la logique métier des inscriptions. Il communique avec Formation-Service pour valider les cours et avec Payment-Service pour l'état des paiements."
    Write-Text "- Payment-Service : Gère les transactions et l'historique des paiements."

    Insert-PageBreak

    # --- CHAP 4: BACKEND ---
    Write-Heading1 "Chapitre 4 : Conception Détaillée (Backend)"
    Write-Text "Le backend est développé en Java avec le framework Spring Boot. Chaque microservice suit une architecture en couches classiques : Controller, Service, Repository, Entity."
    
    Write-Heading2 "4.1. Modèle de Données (Entités)"
    Write-Text "Les entités sont définies via JPA (Hibernate). Contrairement à un monolithe, il n'y a pas de relations @ManyToOne physiques entre les entités de différents services. Nous utilisons des références par ID (Loosely Coupled)."
    Write-Text "Exemple : L'entité Inscription contient un long 'formationId' et non un objet Formation. La jointure se fait logiquement au niveau applicatif si nécessaire, via des appels API."
    
    Write-Heading2 "4.2. Pattern DTO (Data Transfer Object)"
    Write-Text "Pour éviter d'exposer nos entités JPA directement (problème de lazy loading, sécurité des données sensibles comme les mots de passe), nous utilisons des DTOs."
    Write-Text "Le mapping entre Entité et DTO est réalisé manuellement via des Builders ou des classes Mappers dédiées."
    
    Write-Heading2 "4.3. Communication Inter-Services (Feign)"
    Write-Text "Nous utilisons OpenFeign pour les communications synchrones. C'est un client HTTP déclaratif qui simplifie les appels REST. Par exemple, le service Inscription définit une interface 'FormationClient' : "
    Write-Text "@FeignClient(name='formation-service') interface FormationClient { @GetMapping('/formations/{id}') FormationDTO getFormation(@PathVariable Long id); }"
    Write-Text "Cette abstraction rend le code métier propre et lisible, masquant la complexité des requêtes HTTP."

    Insert-PageBreak

    # --- CHAP 5: SECURITE ---
    Write-Heading1 "Chapitre 5 : Sécurité Avancée"
    Write-Text "La sécurité est un pilier fondamental de EduFlow. Nous avons mis en place une authentification stateless basée sur JWT (JSON Web Token)."
    
    Write-Heading2 "5.1. Flux d'Authentification"
    Write-Text "1. L'utilisateur envoie ses identifiants (POST /login) à l'Auth-Service."
    Write-Text "2. L'Auth-Service vérifie le hash du mot de passe (BCrypt) en base."
    Write-Text "3. Si valide, il génère un token JWT signé avec une clé secrète (HS256). Ce token contient le 'sub' (email), les 'roles' et la date d'expiration."
    
    Write-Heading2 "5.2. Sécurisation à la Gateway"
    Write-Text "L'API Gateway agit comme un pare-feu applicatif. Nous avons implémenté un 'AuthenticationFilter' personnalisé :"
    Write-Text "- Il intercepte chaque requête entrante."
    Write-Text "- Il vérifie la présence du header 'Authorization'."
    Write-Text "- Il valide la signature du token."
    Write-Text "- S'il est valide, il extrait l'ID utilisateur et l'injecte dans les headers de la requête transmise aux microservices (Header Enrichment). Cela permet aux microservices de savoir 'qui' fait la demande sans avoir à revérifier le token eux-mêmes."

    Insert-PageBreak

    # --- CHAP 6: FRONTEND ---
    Write-Heading1 "Chapitre 6 : Développement Frontend (Angular)"
    Write-Text "Le frontend est une Single Page Application (SPA) développée avec Angular 16."
    
    Write-Heading2 "6.1. Architecture des Composants"
    Write-Text "L'application est structurée en modules :"
    Write-Text "- AuthModule : Composants Login et Register."
    Write-Text "- DashboardModule : Contient les vues Admin et Étudiant, protégées par des Guards."
    Write-Text "- SharedModule : Composants réutilisables (Navbar, Cards, Loaders)."
    
    Write-Heading2 "6.2. Intégration API"
    Write-Text "Nous utilisons 'HttpClient' pour communiquer avec la Gateway. Un Intercepteur HTTP ('ApiInterceptor') a été mis en place pour ajouter automatiquement le Token JWT dans le header de chaque requête sortante, évitant la répétition de code dans chaque service Angular."
    
    Write-Heading2 "6.3. Design System"
    Write-Text "Nous avons opté pour un design 'Glassmorphism' moderne, utilisant des transparences, des flous d'arrière-plan et des dégradés subtils. Le framework Bootstrap est utilisé pour la grille responsive, assurant une compatibilité mobile et desktop."

    Insert-PageBreak

    # --- CHAP 7: DEPLOIEMENT ---
    Write-Heading1 "Chapitre 7 : Déploiement et Conteneurisation"
    Write-Text "Pour garantir que l'application fonctionne de la même manière en développement et en production, nous utilisons Docker."
    
    Write-Heading2 "7.1. Dockerfiles"
    Write-Text "Chaque microservice possède son propre Dockerfile multi-stage. Nous utilisons une image de base légère 'eclipse-temurin:17-jre-alpine' pour minimiser la taille des conteneurs et la surface d'attaque."
    
    Write-Heading2 "7.2. Orchestration"
    Write-Text "Bien que Kubernetes soit la cible finale idéale, pour ce projet académique, nous utilisons Docker Compose pour orchestrer le lancement des conteneurs. Le fichier docker-compose.yml définit les services, les réseaux virtuels et les volumes persistants pour les bases de données."

    Insert-PageBreak

    # --- CHAP 8: CONCLUSION ---
    Write-Heading1 "Chapitre 8 : Conclusion et Perspectives"
    Write-Text "Ce projet de fin de module nous a permis de mettre en pratique les concepts avancés de l'ingénierie logicielle moderne. Nous avons réussi à concevoir et déployer une architecture microservices fonctionnelle, résiliente et sécurisée."
    
    Write-Heading2 "Bilan"
    Write-Text "- Objectifs atteints : La plateforme permet l'inscription et la gestion complète des formations."
    Write-Text "- Compétences acquises : Maîtrise de Spring Cloud, Angular, et des problématiques de systèmes distribués (consistance éventuelle, latence réseau)."
    
    Write-Heading2 "Perspectives d'avenir"
    Write-Text "- Monitoring : Ajout de Prometheus et Grafana pour visualiser les métriques en temps réel."
    Write-Text "- Tracing Distribué : Implémentation de Zipkin pour suivre les requêtes à travers les différents services."
    Write-Text "- CI/CD : Mise en place d'un pipeline Jenkins pour automatiser les tests et le déploiement."
    
    $selection.TypeParagraph()
    $selection.TypeParagraph()
    Write-Text "FIN DU RAPPORT."

    # Footer Numbering
    foreach ($sec in $doc.Sections) {
        $sec.Footers.Item(1).PageNumbers.Add() 
    }

    # Save
    $path = "C:\Users\MSI\Desktop\Rahma_Chriha_Rapport_EduFlow_Long.docx"
    $doc.SaveAs([ref]$path)
    Write-Host "Success"

}
catch {
    Write-Error "Erreur: $($_.Exception.Message)"
}
