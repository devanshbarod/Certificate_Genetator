package com.cart.CertGenetator.Repo;

import com.cart.CertGenetator.Entity.Inquire;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface InquireRepo extends JpaRepository<Inquire, Long> {
}
