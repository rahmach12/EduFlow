package com.universite.formation.service;

import com.universite.formation.dto.FormationDTO;
import com.universite.formation.entity.Categorie;
import com.universite.formation.entity.Formation;
import com.universite.formation.repository.CategorieRepository;
import com.universite.formation.repository.FormationRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class FormationServiceImpl implements IFormationService {

    @Autowired
    private FormationRepository repository;

    @Autowired
    private CategorieRepository categorieRepository;

    @Override
    public List<FormationDTO> getAllFormations() {
        return repository.findAll().stream()
                .map(this::mapToDTO)
                .collect(Collectors.toList());
    }

    @Override
    public Optional<FormationDTO> getFormationById(Long id) {
        return repository.findById(id).map(this::mapToDTO);
    }

    @Override
    public FormationDTO createFormation(FormationDTO dto) {
        if (dto.getDuree() <= 0) {
            throw new RuntimeException("La durée doit être supérieure à 0");
        }
        Formation formation = mapToEntity(dto);
        return mapToDTO(repository.save(formation));
    }

    @Override
    public FormationDTO updateFormation(Long id, FormationDTO dto) {
        Formation existing = repository.findById(id)
                .orElseThrow(() -> new RuntimeException("Formation non trouvée"));

        existing.setTitre(dto.getTitre());
        existing.setDescription(dto.getDescription());
        existing.setDuree(dto.getDuree());

        if (dto.getCategorieId() != null) {
            Categorie cat = categorieRepository.findById(dto.getCategorieId()).orElse(null);
            existing.setCategorie(cat);
        }

        return mapToDTO(repository.save(existing));
    }

    @Override
    public void deleteFormation(Long id) {
        repository.deleteById(id);
    }

    private FormationDTO mapToDTO(Formation f) {
        return FormationDTO.builder()
                .id(f.getId())
                .titre(f.getTitre())
                .description(f.getDescription())
                .duree(f.getDuree())
                .categorieId(f.getCategorie() != null ? f.getCategorie().getId() : null)
                .build();
    }

    private Formation mapToEntity(FormationDTO dto) {
        Formation f = new Formation();
        f.setId(dto.getId());
        f.setTitre(dto.getTitre());
        f.setDescription(dto.getDescription());
        f.setDuree(dto.getDuree());

        if (dto.getCategorieId() != null) {
            Categorie cat = categorieRepository.findById(dto.getCategorieId()).orElse(null);
            f.setCategorie(cat);
        }
        return f;
    }
}
