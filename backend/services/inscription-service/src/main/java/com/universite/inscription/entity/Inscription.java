package com.universite.inscription.entity;

import javax.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDate;

@Entity
@Data
@AllArgsConstructor
@NoArgsConstructor
public class Inscription {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private Long etudiantId; // ID venant du User-Service
    private Long formationId; // ID venant du Formation-Service

    private LocalDate dateInscription;
    private String statut; // EN_ATTENTE, VALIDEE, REFUSEE
}
