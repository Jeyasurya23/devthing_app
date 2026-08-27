package com.devthing.devthing_spring.repo.user;

import com.devthing.devthing_spring.model.user.Users;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UserRepo extends JpaRepository<Users, Long> {

    Optional<Users> getByEmail(String email);
    Optional<Users> findByRefreshToken(String refreshToken);
    Optional<Users> getByUsername(String username);
    Users findByEmail(String email);
    Users findByUsername(String username);
    boolean existsByEmail(String email);
    boolean existsByUsername(String username);
    Optional<Users> findByEmailOrPendingEmail(
            String email,
            String pendingEmail
    );
}
