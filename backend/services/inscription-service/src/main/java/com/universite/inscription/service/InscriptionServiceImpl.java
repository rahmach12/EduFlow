package com.universite.inscription.service;

import com.universite.inscription.client.FormationClient;
import com.universite.inscription.dto.InscriptionDTO;
import com.universite.inscription.entity.Inscription;
import com.universite.inscription.repository.InscriptionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class InscriptionServiceImpl implements IInscriptionService {

    @Autowired
    private InscriptionRepository repository;

    @Autowired
    private FormationClient formationClient;

    @Override
    public List<InscriptionDTO> getAllInscriptions() {
        return repository.findAll().stream()
                .map(this::mapToDTO)
                .collect(Collectors.toList());
    }

    @Override
    public Optional<InscriptionDTO> getInscriptionById(Long id) {
        return repository.findById(id).map(this::mapToDTO);
    }

    @Override
    public List<InscriptionDTO> getInscriptionsByEtudiant(Long etudiantId) {
        return repository.findByEtudiantId(etudiantId).stream()
                .map(this::mapToDTO)
                .collect(Collectors.toList());
    }

    @Override
    public InscriptionDTO inscrire(InscriptionDTO dto) {
        // Logic: Check if already inscribed
        List<Inscription> existing = repository.findByEtudiantId(dto.getEtudiantId());
        boolean alreadyInscribed = existing.stream()
                .anyMatch(i -> i.getFormationId().equals(dto.getFormationId()));

        if (alreadyInscribed) {
            throw new RuntimeException("L'étudiant est déjà inscrit à cette formation");
        }

        // Validation: Verify formation exists via Feign
        try {
            Object formation = formationClient.getFormation(dto.getFormationId());
            if (formation == null)
                throw new RuntimeException("Formation introuvable");
        } catch (Exception e) {
            e.printStackTrace(); // Log full stack trace
            throw new RuntimeException("Impossible de contacter le service Formation: " + e.getMessage());
        }

        Inscription inscription = mapToEntity(dto);
        inscription.setDateInscription(LocalDate.now());
        inscription.setStatut("EN_ATTENTE");
        return mapToDTO(repository.save(inscription));
    }

    @Override
    public InscriptionDTO updateStatut(Long id, String statut) {
        Inscription i = repository.findById(id)
                .orElseThrow(() -> new RuntimeException("Inscription non trouvée"));
        i.setStatut(statut);
        return mapToDTO(repository.save(i));
    }

    @Override
    public void deleteInscription(Long id) {
        if (!repository.existsById(id)) {
            throw new RuntimeException("Inscription non trouvée");
        }
        repository.deleteById(id);
    }

    private InscriptionDTO mapToDTO(Inscription i) {
        return InscriptionDTO.builder()
                .id(i.getId())
                .etudiantId(i.getEtudiantId())
                .formationId(i.getFormationId())
                .dateInscription(i.getDateInscription())
                .statut(i.getStatut())
                .build();
    }

    private Inscription mapToEntity(InscriptionDTO dto) {
        Inscription i = new Inscription();
        i.setId(dto.getId());
        i.setEtudiantId(dto.getEtudiantId());
        i.setFormationId(dto.getFormationId());
        i.setDateInscription(dto.getDateInscription());
        i.setStatut(dto.getStatut());
        return i;
    }
}
