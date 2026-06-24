package com.cart.CertGenetator;

import com.cart.CertGenetator.Entity.Certificate;
import com.cart.CertGenetator.Entity.Inquire;
import com.cart.CertGenetator.Entity.Login;
import com.cart.CertGenetator.Entity.Registration;
import com.cart.CertGenetator.Repo.CertificateRepo;
import com.cart.CertGenetator.Repo.RegistrationRepo;
import com.cart.CertGenetator.Service.CertificateService;
import com.cart.CertGenetator.Service.InquireService;
import com.cart.CertGenetator.Service.LoginService;
import com.cart.CertGenetator.Service.RegistationService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.util.List;

@Controller
public class HomeController {

    @Autowired
    RegistationService service;

    @RequestMapping("/")
    public String index(){
        return "index.jsp";
    }

    @Autowired
    private LoginService service2;

    @RequestMapping("/register")
    public String saveData(Registration registration, Login login){
        System.out.println(registration.getUsername());
        service.insert(registration);
        service2.insert(login);
        return "Login.jsp";
    }


    @RequestMapping("/Login")
    public String LoginUser(@RequestParam String username, @RequestParam String password, Model model){
        System.out.println(username);
        Login user = service2.getUserByUsername(username);

        String role2=user.getRole();
        String name = user.getUsername();
        String pass = user.getPassword();
        System.out.println(pass);
        if(role2.equals("USER"))
        {
            if (name.equals(username) && pass.equals(password)){
                model.addAttribute("username", name);
                return "Userhome.jsp";
            }
            else {
                return "Wrong username and password";
            }
        }
        else if (role2.equals("ADMIN")){
            if (name.equals(username) && pass.equals(password)){
                return "Adminhome.jsp";
            }
            else {
                return "Wrong admin-name and password";
            }
        }
        return "#";
    }

    @Autowired
    private CertificateService certificateService;
    @PostMapping("/generate")
    public String generate(
            Certificate certificate,
            @RequestParam String username,
            @RequestParam String name,
            @RequestParam String course,
            @RequestParam String grade,
            @RequestParam String duration,
            @RequestParam String date,
            @RequestParam String certificateNo,
            Model model
    ) throws IOException {

        String imagePath = certificateService.generateCertificate(username,name, course, grade, duration, date, certificateNo);
        certificate.setCertificateUrl(imagePath);
        certificateService.insert(certificate);

        model.addAttribute("certPath", imagePath);

        return "certificate.jsp";
    }

    @Controller
    public class ProductController {

        @Autowired
        private RegistrationRepo repository;

        @GetMapping("/showuser")
        public String viewUsers(Model model) {

            List<Registration> usersList = repository.findAll();

            model.addAttribute("users", usersList);

            return "Allusers.jsp";
        }
    }
    @Autowired
    private RegistrationRepo userRepository;

    @GetMapping("/admincertificate")
    public String getCreteCertifcate(@RequestParam("id") Long id, HttpSession session) {

        Registration user = userRepository.findById(id).orElse(null);

        if (user != null) {
            session.setAttribute("admincertificate", user);
            return "admincertificategenrate.jsp"; // JSP name
        } else {
            return "error";
        }
    }

    @Autowired
    private CertificateRepo certificateRepo;

    @GetMapping("/usercertificate")
    public String getUserCertificate(@RequestParam("username") String username, HttpSession session) {

        Certificate user2 = certificateRepo.findByUsername(username);
        System.out.println(user2);
        if (user2 != null) {
            session.setAttribute("usercertificate", user2);
            return "Showusercertificate.jsp";
        } else {
            return "No user found";
        }
    }

    @Autowired
    private RegistationService regi2;

    @GetMapping("deleteUser/{id}")
    public String DeleteUser(@PathVariable("id") long id){
        regi2.deleteUser(id);
        System.out.println(id);
        return "redirect:/Allusers.jsp";
    }

    @Autowired
    private CertificateRepo certificateRepo2;

    @GetMapping("/showcertificate")
    public String viewCertificate(Model model) {

        List<Certificate> cert = certificateRepo2.findAll();

        model.addAttribute("cert", cert);

        return "AllCertificates.jsp";
    }
    @Autowired
    private CertificateService cert2;

    @GetMapping("deletecert/{id}")
    public String DeleteCert(@PathVariable("id") long id){
        cert2.deleteUser(id);
        System.out.println(id);
        return "redirect:/showcertificate";
    }

    @Autowired
    InquireService service6;
    @PostMapping("/inquire")
    public String saveData(Inquire inquire){
        System.out.println(inquire.getName());
        service6.insert(inquire);
        return "Userhome.jsp";
    }
}