package com.cart.CertGenetator.Service;

import com.cart.CertGenetator.Entity.Login;
import com.cart.CertGenetator.Entity.Registration;
import com.cart.CertGenetator.Repo.LoginRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class LoginService {

    @Autowired
    LoginRepo repo;

    public void insert(Login login){
        repo.save(login);
    }
    public Login getUserByUsername(String username) {
        return repo.findByUsername(username);
    }
}
