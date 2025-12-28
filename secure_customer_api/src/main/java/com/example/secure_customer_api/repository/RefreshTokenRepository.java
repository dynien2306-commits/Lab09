package com.example.secure_customer_api.repository;

import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import com.example.secure_customer_api.entity.RefreshToken;
import com.example.secure_customer_api.entity.User;

public interface RefreshTokenRepository extends JpaRepository<RefreshToken, Long> {
    Optional<RefreshToken> findByToken(String token);

    void deleteByUser(User user); // to logout or delete old token

}
