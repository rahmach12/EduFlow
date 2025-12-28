package com.universite.formation.service;

import com.universite.formation.dto.CategorieDTO;
import com.universite.formation.entity.Categorie;
import com.universite.formation.repository.CategorieRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class CategorieServiceImpl implements ICategorieService {

    @Autowired
    private CategorieRepository repository;

    @Override
    public List<CategorieDTO> getAllCategories() {
        return repository.findAll().stream()
                .map(this::mapToDTO)
                .collect(Collectors.toList());
    }

    @Override
    public Optional<CategorieDTO> getCategorieById(Long id) {
        return repository.findById(id).map(this::mapToDTO);
    }

    @Override
    public CategorieDTO createCategorie(CategorieDTO dto) {
        Categorie cat = new Categorie();
        cat.setNom(dto.getNom());
        return mapToDTO(repository.save(cat));
    }

    @Override
    public CategorieDTO updateCategorie(Long id, CategorieDTO dto) {
        Categorie existing = repository.findById(id)
                .orElseThrow(() -> new RuntimeException("Categorie non trouvée"));
        existing.setNom(dto.getNom());
        return mapToDTO(repository.save(existing));
    }

    @Override
    public void deleteCategorie(Long id) {
        repository.deleteById(id);
    }

    private CategorieDTO mapToDTO(Categorie c) {
        return CategorieDTO.builder()
                .id(c.getId())
                .nom(c.getNom())
                .build();
    }
}
