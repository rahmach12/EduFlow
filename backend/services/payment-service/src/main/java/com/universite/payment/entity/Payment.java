package com.universite.payment.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Data
@AllArgsConstructor
@NoArgsConstructor
@Table(name = "payments")
public class Payment {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private Long etudiantId; // Link to user-service
    private Long inscriptionId; // Link to inscription-service
    private Double montant;
    private String modePaiement; // e.g., CARTE, VIREMENT, ESPECE
    private LocalDateTime datePaiement;

    @Enumerated(EnumType.STRING)
    private PaymentStatus status;
}
