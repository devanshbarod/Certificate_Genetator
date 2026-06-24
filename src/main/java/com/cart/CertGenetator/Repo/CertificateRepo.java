package com.cart.CertGenetator.Repo;

import com.cart.CertGenetator.Entity.Certificate;
import com.cart.CertGenetator.Entity.Registration;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface CertificateRepo extends JpaRepository<Certificate, Long> {
    Certificate findByUsername(String username);
}
