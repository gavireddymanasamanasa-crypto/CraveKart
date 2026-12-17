
package com.tap.service;

public class EmailTest {

    public static void main(String[] args) {

        EmailService emailService = new EmailService();

        String recipientEmail = System.getenv("CRAVEKART_EMAIL");

        String subject = "CraveKart - Test Email";

        String emailContent =
                "<h2>Welcome to CraveKart!</h2>"
                + "<p>Your email configuration is working.</p>"
                + "<p>Test email sent successfully.</p>";

        emailService.sendEmail(
                recipientEmail,
                subject,
                emailContent
        );
    }
}
