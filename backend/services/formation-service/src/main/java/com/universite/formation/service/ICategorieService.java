package com.universite.formation.service;

import com.universite.formation.dto.CategorieDTO;
import java.util.List;
import java.util.Optional;

public interface ICategorieService {
    List<CategorieDTO> getAllCategories();

    Optional<CategorieDTO> getCategorieById(Long id);

    CategorieDTO createCategorie(CategorieDTO dto);

    CategorieDTO updateCategorie(Long id, CategorieDTO dto);

    void deleteCategorie(Long id);
}
