package com.universite.inscription.client;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

// Ce client contacte le FORMATION-SERVICE
@FeignClient(name = "FORMATION-SERVICE")
public interface FormationClient {
    @GetMapping("/formations/{id}")
    Object getFormation(@PathVariable("id") Long id);
}
