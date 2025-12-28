package com.universite.formation.controller;

import com.universite.formation.dto.FormationDTO;
import com.universite.formation.model.ApiResponse;
import com.universite.formation.service.IFormationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/formations")
public class FormationController {

    @Autowired
    private IFormationService formationService;

    @GetMapping
    public ResponseEntity<ApiResponse<List<FormationDTO>>> getAll() {
        return ResponseEntity.ok(ApiResponse.ok(formationService.getAllFormations()));
    }

    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<FormationDTO>> getById(@PathVariable Long id) {
        return formationService.getFormationById(id)
                .map(f -> ResponseEntity.ok(ApiResponse.ok(f)))
                .orElse(ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(ApiResponse.error("Formation non trouvée")));
    }

    @PostMapping
    public ResponseEntity<ApiResponse<FormationDTO>> create(@RequestBody FormationDTO dto) {
        FormationDTO created = formationService.createFormation(dto);
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.ok("Formation créée avec succès", created));
    }

    @PutMapping("/{id}")
    public ResponseEntity<ApiResponse<FormationDTO>> update(@PathVariable Long id, @RequestBody FormationDTO dto) {
        try {
            FormationDTO updated = formationService.updateFormation(id, dto);
            return ResponseEntity.ok(ApiResponse.ok("Formation mise à jour", updated));
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(ApiResponse.error(e.getMessage()));
        }
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<ApiResponse<Void>> delete(@PathVariable Long id) {
        formationService.deleteFormation(id);
        return ResponseEntity.ok(ApiResponse.ok("Formation supprimée", null));
    }
}
