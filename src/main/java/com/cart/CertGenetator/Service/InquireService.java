package com.cart.CertGenetator.Service;

import com.cart.CertGenetator.Entity.Inquire;
import com.cart.CertGenetator.Entity.Login;
import com.cart.CertGenetator.Repo.InquireRepo;
import com.cart.CertGenetator.Repo.LoginRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class InquireService {
    @Autowired
    InquireRepo repo;

    public void insert(Inquire inquire){
        repo.save(inquire);
    }
}
