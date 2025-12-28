package com.universite.inscription.controller;

import com.universite.inscription.dto.InscriptionDTO;
import com.universite.inscription.model.ApiResponse;
import com.universite.inscription.service.IInscriptionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/inscriptions")
public class InscriptionController {

    @Autowired
    private IInscriptionService inscriptionService;

    @GetMapping
    public ResponseEntity<ApiResponse<List<InscriptionDTO>>> getAll() {
        return ResponseEntity.ok(ApiResponse.ok(inscriptionService.getAllInscriptions()));
    }

    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<InscriptionDTO>> getById(@PathVariable Long id) {
        return inscriptionService.getInscriptionById(id)
                .map(i -> ResponseEntity.ok(ApiResponse.ok(i)))
                .orElse(ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(ApiResponse.error("Inscription non trouvée")));
    }

    @GetMapping("/my")
    public ResponseEntity<ApiResponse<List<InscriptionDTO>>> getMyInscriptions(
            @RequestHeader(value = "loggedInUserId", required = true) String userId) {
        return ResponseEntity.ok(ApiResponse.ok(inscriptionService.getInscriptionsByEtudiant(Long.parseLong(userId))));
    }

    @GetMapping("/etudiant/{etudiantId}")
    public ResponseEntity<ApiResponse<List<InscriptionDTO>>> getByEtudiant(@PathVariable Long etudiantId) {
        return ResponseEntity.ok(ApiResponse.ok(inscriptionService.getInscriptionsByEtudiant(etudiantId)));
    }

    @PostMapping
    public ResponseEntity<ApiResponse<InscriptionDTO>> inscrire(@RequestBody InscriptionDTO dto,
            @RequestHeader(value = "loggedInUserId", required = false) String userId) {
        try {
            if (userId != null && !userId.isEmpty() && !userId.equals("null")) {
                dto.setEtudiantId(Long.parseLong(userId));
            }
            InscriptionDTO created = inscriptionService.inscrire(dto);
            return ResponseEntity.status(HttpStatus.CREATED)
                    .body(ApiResponse.ok("Inscription réussie", created));
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                    .body(ApiResponse.error(e.getMessage()));
        }
    }

    @PutMapping("/{id}/statut")
    public ResponseEntity<ApiResponse<InscriptionDTO>> updateStatut(@PathVariable Long id,
            @RequestParam String statut) {
        try {
            InscriptionDTO updated = inscriptionService.updateStatut(id, statut);
            return ResponseEntity.ok(ApiResponse.ok("Statut mis à jour", updated));
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(ApiResponse.error(e.getMessage()));
        }
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<ApiResponse<Void>> delete(@PathVariable Long id) {
        try {
            inscriptionService.deleteInscription(id);
            return ResponseEntity.ok(ApiResponse.ok("Inscription supprimée", null));
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(ApiResponse.error(e.getMessage()));
        }
    }
}
