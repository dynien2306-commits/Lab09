package com.example.secure_customer_api.service;

import java.util.Optional;

import com.example.secure_customer_api.entity.RefreshToken;

public interface RefreshTokenService {
    RefreshToken createRefreshToken(String username);

    RefreshToken verifyExpiration(RefreshToken token);

    Optional<RefreshToken> findByToken(String token);
}
