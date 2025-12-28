package com.universite.formation.controller;

import com.universite.formation.dto.CategorieDTO;
import com.universite.formation.model.ApiResponse;
import com.universite.formation.service.ICategorieService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/categories")
public class CategorieController {

    @Autowired
    private ICategorieService service;

    @GetMapping
    public ResponseEntity<ApiResponse<List<CategorieDTO>>> getAll() {
        return ResponseEntity.ok(ApiResponse.ok(service.getAllCategories()));
    }

    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<CategorieDTO>> getById(@PathVariable Long id) {
        return service.getCategorieById(id)
                .map(c -> ResponseEntity.ok(ApiResponse.ok(c)))
                .orElse(ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(ApiResponse.error("Categorie non trouvée")));
    }

    @PostMapping
    public ResponseEntity<ApiResponse<CategorieDTO>> create(@RequestBody CategorieDTO dto) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.ok("Categorie créée", service.createCategorie(dto)));
    }

    @PutMapping("/{id}")
    public ResponseEntity<ApiResponse<CategorieDTO>> update(@PathVariable Long id, @RequestBody CategorieDTO dto) {
        try {
            return ResponseEntity.ok(ApiResponse.ok("Categorie mise à jour", service.updateCategorie(id, dto)));
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiResponse.error(e.getMessage()));
        }
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<ApiResponse<Void>> delete(@PathVariable Long id) {
        service.deleteCategorie(id);
        return ResponseEntity.ok(ApiResponse.ok("Categorie supprimée", null));
    }
}
