package com.universite.auth.controller;

import com.universite.auth.dto.AuthRequest;
import com.universite.auth.entity.UserCredential;
import com.universite.auth.model.ApiResponse;
import com.universite.auth.service.IAuthService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/auth")
public class AuthController {

    @Autowired
    private IAuthService service;

    @Autowired
    private AuthenticationManager authenticationManager;

    @PostMapping("/register")
    public ResponseEntity<ApiResponse<String>> addNewUser(@RequestBody UserCredential user) {
        String msg = service.saveUser(user);
        return ResponseEntity.ok(ApiResponse.ok(msg, null));
    }

    @PostMapping("/login")
    public ResponseEntity<ApiResponse<Map<String, String>>> getToken(@RequestBody AuthRequest authRequest) {
        Authentication authenticate = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(authRequest.getEmail(), authRequest.getPassword()));

        if (authenticate.isAuthenticated()) {
            UserCredential user = service.getUser(authRequest.getEmail());
            String token = service.generateToken(authRequest.getEmail(), user.getRole(), user.getId());

            Map<String, String> data = new HashMap<>();
            data.put("token", token);
            data.put("role", user.getRole());
            data.put("email", user.getEmail());

            return ResponseEntity.ok(ApiResponse.ok("Login successful", data));
        } else {
            return ResponseEntity.status(401).body(ApiResponse.error("Invalid credentials"));
        }
    }

    @GetMapping("/validate")
    public ResponseEntity<ApiResponse<String>> validateToken(@RequestParam("token") String token) {
        try {
            service.validateToken(token);
            return ResponseEntity.ok(ApiResponse.ok("Token is valid", null));
        } catch (Exception e) {
            return ResponseEntity.status(401).body(ApiResponse.error("Token is invalid"));
        }
    }
}
