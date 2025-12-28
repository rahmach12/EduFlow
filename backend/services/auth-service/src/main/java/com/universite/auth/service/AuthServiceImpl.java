package com.universite.auth.service;

import com.universite.auth.entity.UserCredential;
import com.universite.auth.repository.UserCredentialRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
public class AuthServiceImpl implements IAuthService {

    @Autowired
    private UserCredentialRepository repository;
    @Autowired
    private PasswordEncoder passwordEncoder;
    @Autowired
    private JwtService jwtService;

    @Override
    public String saveUser(UserCredential credential) {
        if (repository.findByEmail(credential.getEmail()).isPresent()) {
            throw new RuntimeException("Email déjà utilisé");
        }
        credential.setPassword(passwordEncoder.encode(credential.getPassword()));
        repository.save(credential);
        return "Utilisateur ajouté avec succès";
    }

    @Override
    public String generateToken(String username, String role, Long userId) {
        return jwtService.generateToken(username, role, userId);
    }

    @Override
    public UserCredential getUser(String email) {
        return repository.findByEmail(email).orElse(null);
    }

    @Override
    public void validateToken(String token) {
        jwtService.validateToken(token);
    }
}
