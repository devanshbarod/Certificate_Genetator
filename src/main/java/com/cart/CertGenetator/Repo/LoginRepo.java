package com.cart.CertGenetator.Repo;

import com.cart.CertGenetator.Entity.Login;
import com.cart.CertGenetator.Entity.Registration;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface LoginRepo extends JpaRepository<Login, Long> {

    Login findByUsername(String username);
}
