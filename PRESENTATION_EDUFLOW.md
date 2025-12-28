# 🎓 EduFlow - Plateforme de Gestion de Formation
### *L'excellence pédagogique par la technologie microservices*

---

## 1. 🚀 Introduction
**EduFlow** est une plateforme moderne et scalable dédiée à la gestion des formations universitaires. Elle permet de connecter étudiants et administrateurs au sein d'une interface fluide et sécurisée.

**Notre Mission :** Simplifier l'accès à la formation grâce à une architecture robuste et une expérience utilisateur premium.

---

## 2. 🏗️ Architecture Technique
Le projet repose sur une architecture **Microservices** distribuée, garantissant flexibilité et passage à l'échelle.

### 🔌 Backend (Spring Boot Ecosystem)
*   **Discovery Service (Eureka)** : Annuaire dynamique des services.
*   **API Gateway** : Point d'entrée unique, sécurisé et routage intelligent.
*   **Config Server** : Centralisation des configurations.
*   **Business Services** :
    *   `Auth-Service` : Gestion des identités et tokens JWT.
    *   `Formation-Service` : Catalogue et gestion des cours.
    *   `Inscription-Service` : Gestion des candidatures et suivis.
    *   `Payment-Service` : Traitement des transactions financières.
    *   `User-Service` : Gestion des profils abonnés.

### 🎨 Frontend (Angular 16)
*   **Design System** : Interface "Glassmorphism" moderne et responsive.
*   **Authentification** : Gestion sécurisée via Interceptors & Guards.
*   **Communication** : Intégration REST avec l'API Gateway.

---

## 3. ✨ Fonctionnalités Clés
### 👨‍🎓 Pour les Étudiants
*   **Catalogue Interactif** : Recherche et consultation des formations.
*   **Inscription en un clic** : Processus simplifié.
*   **Paiement Sécurisé** : Gestion transparente des frais de scolarité.
*   **Tableau de Bord Personnel** : Suivi des inscriptions en temps réel.

### 👨‍💼 Pour les Administrateurs
*   **Dashboard Global** : Statistiques et métriques clés (KPIs).
*   **Gestion CRUD** : Contrôle total sur les formations et utilisateurs.
*   **Supervision** : Vue d'ensemble des inscriptions et des paiements.

---

## 4. 🛠️ Stack Technologique
| Domaine | Technologies |
| :--- | :--- |
| **Backend** | Java 17, Spring Boot 2.7, Spring Cloud |
| **Data** | MySQL, H2 Database, Spring Data JPA |
| **Sécurité** | Spring Security, JWT (JSON Web Tokens) |
| **Frontend** | Angular 16, TypeScript, CSS3 (Custom) |
| **Outils** | Maven, Postman, Git |

---

## 5.  scénario de Démonstration
1.  **Authentification & Sécurité** : Connexion sécurisée (JWT).
2.  **Parcours Étudiant** : Découverte d'une formation -> Inscription -> Paiement.
3.  **Parcours Admin** : Création d'une formation -> Visualisation des stats -> Gestion des utilisateurs.

---

### *EduFlow - Ready for the Future of Education.*
