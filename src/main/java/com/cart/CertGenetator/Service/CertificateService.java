package com.cart.CertGenetator.Service;

import com.cart.CertGenetator.Entity.Certificate;
import com.cart.CertGenetator.Entity.Registration;
import com.cart.CertGenetator.Repo.CertificateRepo;
import com.cart.CertGenetator.Repo.RegistrationRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import javax.imageio.ImageIO;
import java.awt.*;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.IOException;

@Service
public class CertificateService {

    public String generateCertificate(String username, String name, String course, String grade,
                                      String duration, String date, String certificateNo) throws IOException {

        // Use getResourceAsStream to ensure it works when packaged as a JAR
        BufferedImage image = ImageIO.read(getClass().getResourceAsStream("/static/certificate.png"));

        Graphics2D g = image.createGraphics();
        g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);

        // Dark Teal Color matching the template
        g.setColor(new Color(60, 90, 95));

        /* ===== DATE (Top Left under 'Date:') ===== */
        g.setFont(new Font("SansSerif", Font.BOLD, 40));
        g.drawString(date, 350, 460);

        /* ===== NAME (Centered on the cursive line) ===== */
        g.setFont(new Font("Serif", Font.ITALIC | Font.BOLD, 80));
        // Centering logic roughly starts here; adjust 350 if name is very long
        g.drawString(name, 850, 620);

        /* ===== COURSE (On the long line) ===== */
        g.setFont(new Font("SansSerif", Font.BOLD, 50));
        g.drawString(course, 980, 800);

        /* ===== GRADE (In the small ' ' quotes) ===== */
        g.setFont(new Font("SansSerif", Font.BOLD, 50));
        g.drawString(grade, 640, 860);

        /* ===== DURATION (On the bottom right line) ===== */
        g.setFont(new Font("SansSerif", Font.BOLD, 50));
        g.drawString(duration+" Months", 1510, 870);

        /* ===== CERTIFICATE NO (Bottom Left) ===== */
        g.setFont(new Font("SansSerif", Font.BOLD, 35));
        g.drawString(" " + certificateNo, 420, 990);

        g.dispose();

        // Save to target/classes so the server can see it immediately without a restart
        File outputDir = new File("target/classes/static/certificates");
        if (!outputDir.exists()) {
            outputDir.mkdirs();
        }

        String fileName = certificateNo + ".png";
        File outputFile = new File(outputDir, fileName);
        ImageIO.write(image, "png", outputFile);

        return "/certificates/" + fileName;
    }

    @Autowired
    CertificateRepo repo;


    public void insert(Certificate certificate) {
        repo.save(certificate);
    }

    public void deleteUser(long id) {
        repo.deleteById(id);
    }
}