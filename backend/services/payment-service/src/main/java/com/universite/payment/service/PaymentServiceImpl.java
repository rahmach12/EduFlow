package com.universite.payment.service;

import com.universite.payment.client.InscriptionClient;
import com.universite.payment.client.UserClient;
import com.universite.payment.dto.PaymentDTO;
import com.universite.payment.entity.Payment;
import com.universite.payment.entity.PaymentStatus;
import com.universite.payment.repository.PaymentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class PaymentServiceImpl implements IPaymentService {

    @Autowired
    private PaymentRepository repository;

    @Autowired
    private UserClient userClient;

    @Autowired
    private InscriptionClient inscriptionClient;

    @Override
    public List<PaymentDTO> getAllPayments() {
        return repository.findAll().stream()
                .map(this::mapToDTO)
                .collect(Collectors.toList());
    }

    @Override
    public Optional<PaymentDTO> getPaymentById(Long id) {
        if (id == null)
            return Optional.empty();
        return repository.findById(id).map(this::mapToDTO);
    }

    @Override
    public List<PaymentDTO> getPaymentsByEtudiant(Long etudiantId) {
        return repository.findByEtudiantId(etudiantId).stream()
                .map(this::mapToDTO)
                .collect(Collectors.toList());
    }

    @Override
    public PaymentDTO processPayment(PaymentDTO dto) {
        // Validation: Verify etudiant exists
        // try {
        // userClient.getUser(dto.getEtudiantId());
        // } catch (Exception e) {
        // System.err.println("Warning: User validation failed, proceeding anyway.
        // Cause: " + e.getMessage());
        // // throw new RuntimeException("Étudiant introuvable");
        // }

        // Validation: Verify inscription exists
        try {
            inscriptionClient.getInscription(dto.getInscriptionId());
        } catch (Exception e) {
            throw new RuntimeException("Inscription introuvable");
        }

        Payment payment = mapToEntity(dto);
        payment.setDatePaiement(LocalDateTime.now());

        // Mock payment processing logic
        if (dto.getMontant() != null && dto.getMontant() > 0) {
            payment.setStatus(PaymentStatus.SUCCEEDED);
            // Update inscription status
            try {
                inscriptionClient.updateStatut(dto.getInscriptionId(), "Payé");
            } catch (Exception e) {
                // Log error but continue as payment was successful
                System.err.println("Failed to update inscription status: " + e.getMessage());
            }
        } else {
            payment.setStatus(PaymentStatus.FAILED);
        }

        return mapToDTO(repository.save(payment));
    }

    @Override
    public PaymentDTO updatePayment(Long id, PaymentDTO dto) {
        if (id == null)
            throw new RuntimeException("ID cannot be null");
        Payment p = repository.findById(id)
                .orElseThrow(() -> new RuntimeException("Payment not found"));
        p.setMontant(dto.getMontant());
        p.setModePaiement(dto.getModePaiement());
        p.setStatus(dto.getStatus());
        return mapToDTO(repository.save(p));
    }

    @Override
    public void deletePayment(Long id) {
        if (id != null) {
            repository.deleteById(id);
        }
    }

    private PaymentDTO mapToDTO(Payment p) {
        return PaymentDTO.builder()
                .id(p.getId())
                .etudiantId(p.getEtudiantId())
                .inscriptionId(p.getInscriptionId())
                .montant(p.getMontant())
                .modePaiement(p.getModePaiement())
                .datePaiement(p.getDatePaiement())
                .status(p.getStatus())
                .build();
    }

    private Payment mapToEntity(PaymentDTO dto) {
        Payment p = new Payment();
        p.setId(dto.getId());
        p.setEtudiantId(dto.getEtudiantId());
        p.setInscriptionId(dto.getInscriptionId());
        p.setMontant(dto.getMontant());
        p.setModePaiement(dto.getModePaiement());
        return p;
    }
}
