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
public class Inquire {

        @Id
        @GeneratedValue(strategy = GenerationType.AUTO)
        private long inqid;
        private String name;
        private String email;
        private long phone;
        private String course;
}
