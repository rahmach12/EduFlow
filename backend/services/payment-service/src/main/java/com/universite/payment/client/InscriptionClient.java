package com.universite.payment.client;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@FeignClient(name = "INSCRIPTION-SERVICE")
public interface InscriptionClient {
    @GetMapping("/inscriptions/{id}")
    Object getInscription(@PathVariable("id") Long id);

    @org.springframework.web.bind.annotation.PutMapping("/inscriptions/{id}/statut")
    void updateStatut(@PathVariable("id") Long id,
            @org.springframework.web.bind.annotation.RequestParam("statut") String statut);
}
