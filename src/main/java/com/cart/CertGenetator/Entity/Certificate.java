package com.cart.CertGenetator.Entity;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import lombok.*;
import org.springframework.stereotype.Component;

@Component
@Entity
@Data
@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class Certificate {

    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private long cno;
    private String username;
    private String name;
    private String course;
    private String grade;
    private String duration;
    private String date;
    private String certificateUrl;

}
