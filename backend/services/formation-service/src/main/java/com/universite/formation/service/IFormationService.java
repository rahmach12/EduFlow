package com.universite.formation.service;

import com.universite.formation.dto.FormationDTO;
import java.util.List;
import java.util.Optional;

public interface IFormationService {
    List<FormationDTO> getAllFormations();

    Optional<FormationDTO> getFormationById(Long id);

    FormationDTO createFormation(FormationDTO dto);

    FormationDTO updateFormation(Long id, FormationDTO dto);

    void deleteFormation(Long id);
}
