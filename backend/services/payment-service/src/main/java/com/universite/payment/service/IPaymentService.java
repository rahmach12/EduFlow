package com.universite.payment.service;

import com.universite.payment.dto.PaymentDTO;
import java.util.List;
import java.util.Optional;

public interface IPaymentService {
    List<PaymentDTO> getAllPayments();

    Optional<PaymentDTO> getPaymentById(Long id);

    List<PaymentDTO> getPaymentsByEtudiant(Long etudiantId);

    PaymentDTO processPayment(PaymentDTO paymentDTO);

    PaymentDTO updatePayment(Long id, PaymentDTO paymentDTO);

    void deletePayment(Long id);
}
