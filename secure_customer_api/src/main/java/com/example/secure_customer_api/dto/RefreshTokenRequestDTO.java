package com.example.secure_customer_api.dto;

import lombok.Data;

@Data
public class RefreshTokenRequestDTO {

    private String refreshToken;

    public RefreshTokenRequestDTO() {

    }

    public RefreshTokenRequestDTO(String refreshToken) {
        this.refreshToken = refreshToken;
    }
}
