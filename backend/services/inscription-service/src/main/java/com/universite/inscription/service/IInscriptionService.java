package com.universite.inscription.service;

import com.universite.inscription.dto.InscriptionDTO;
import java.util.List;
import java.util.Optional;

public interface IInscriptionService {
    List<InscriptionDTO> getAllInscriptions();

    Optional<InscriptionDTO> getInscriptionById(Long id);

    List<InscriptionDTO> getInscriptionsByEtudiant(Long etudiantId);

    InscriptionDTO inscrire(InscriptionDTO dto);

    InscriptionDTO updateStatut(Long id, String statut);

    void deleteInscription(Long id);
}
