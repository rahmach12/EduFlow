package com.universite.inscription.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class InscriptionDTO {
    private Long id;
    private Long etudiantId;
    private Long formationId;
    private LocalDate dateInscription;
    private String statut;
}
