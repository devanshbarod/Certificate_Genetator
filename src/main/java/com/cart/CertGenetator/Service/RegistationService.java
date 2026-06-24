package com.cart.CertGenetator.Service;

import com.cart.CertGenetator.Entity.Login;
import com.cart.CertGenetator.Entity.Registration;
import com.cart.CertGenetator.Repo.LoginRepo;
import com.cart.CertGenetator.Repo.RegistrationRepo;
import lombok.extern.java.Log;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class RegistationService {

    @Autowired
    RegistrationRepo repo;

    public void insert(Registration registration) {
        repo.save(registration);
    }

    @Autowired
    private RegistrationRepo repository;
    public List<Registration> getAllUsers() {
        // Returns a List of all entities in the database
        return repository.findAll();
    }

    public Optional<Registration> findById(long id) {
        return repository.findById(id);
    }

    public void deleteUser(long id) {
        repository.deleteById(id);
    }
}