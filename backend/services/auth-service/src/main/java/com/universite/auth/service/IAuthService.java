package com.universite.auth.service;

import com.universite.auth.entity.UserCredential;

public interface IAuthService {
    String saveUser(UserCredential credential);

    String generateToken(String username, String role, Long userId);

    UserCredential getUser(String email);

    void validateToken(String token);
}
