package com.universite.formation.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class FormationDTO {
    private Long id;
    private String titre;
    private String description;
    private int duree;
    private Long categorieId;
}
