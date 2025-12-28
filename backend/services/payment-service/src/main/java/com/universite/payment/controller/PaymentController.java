package com.universite.payment.controller;

import com.universite.payment.dto.PaymentDTO;
import com.universite.payment.model.ApiResponse;
import com.universite.payment.service.IPaymentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/payments")
public class PaymentController {

    @Autowired
    private IPaymentService paymentService;

    @GetMapping
    public ResponseEntity<ApiResponse<List<PaymentDTO>>> getAll() {
        return ResponseEntity.ok(ApiResponse.ok(paymentService.getAllPayments()));
    }

    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<PaymentDTO>> getById(@PathVariable Long id) {
        return paymentService.getPaymentById(id)
                .map(p -> ResponseEntity.ok(ApiResponse.ok(p)))
                .orElse(ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(ApiResponse.error("Payment not found")));
    }

    @GetMapping("/my")
    public ResponseEntity<ApiResponse<List<PaymentDTO>>> getMyPayments(
            @RequestHeader(value = "loggedInUserId", required = true) String userId) {
        return ResponseEntity.ok(ApiResponse.ok(paymentService.getPaymentsByEtudiant(Long.parseLong(userId))));
    }

    @GetMapping("/etudiant/{etudiantId}")
    public ResponseEntity<ApiResponse<List<PaymentDTO>>> getByEtudiant(@PathVariable Long etudiantId) {
        return ResponseEntity.ok(ApiResponse.ok(paymentService.getPaymentsByEtudiant(etudiantId)));
    }

    @PostMapping
    public ResponseEntity<ApiResponse<PaymentDTO>> pay(@RequestBody PaymentDTO dto,
            @RequestHeader(value = "loggedInUserId", required = false) String userId) {
        if (userId != null && !userId.isEmpty() && !userId.equals("null")) {
            dto.setEtudiantId(Long.parseLong(userId));
        }
        PaymentDTO processed = paymentService.processPayment(dto);
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.ok("Payment processed", processed));
    }

    @PutMapping("/{id}")
    public ResponseEntity<ApiResponse<PaymentDTO>> update(@PathVariable Long id, @RequestBody PaymentDTO dto) {
        try {
            PaymentDTO updated = paymentService.updatePayment(id, dto);
            return ResponseEntity.ok(ApiResponse.ok("Payment updated", updated));
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(ApiResponse.error(e.getMessage()));
        }
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<ApiResponse<Void>> delete(@PathVariable Long id) {
        paymentService.deletePayment(id);
        return ResponseEntity.ok(ApiResponse.ok("Payment record deleted", null));
    }
}
