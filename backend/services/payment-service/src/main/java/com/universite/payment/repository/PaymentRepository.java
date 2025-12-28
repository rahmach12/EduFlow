package com.universite.payment.repository;

import com.universite.payment.entity.Payment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface PaymentRepository extends JpaRepository<Payment, Long> {
    List<Payment> findByEtudiantId(Long etudiantId);

    List<Payment> findByInscriptionId(Long inscriptionId);
}
