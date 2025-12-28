package com.universite.payment.dto;

import com.universite.payment.entity.PaymentStatus;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class PaymentDTO {
    private Long id;
    private Long etudiantId;
    private Long inscriptionId;
    private Double montant;
    private String modePaiement;
    private LocalDateTime datePaiement;
    private PaymentStatus status;
}
