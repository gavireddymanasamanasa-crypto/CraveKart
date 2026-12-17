
package com.tap.service;

import java.util.Properties;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class EmailService {

    public void sendEmail(
            String recipientEmail,
            String subject,
            String emailContent
    ) {

        // Step 1: SMTP Configuration

        Properties properties = new Properties();

        properties.put("mail.smtp.host", "smtp.gmail.com");
        properties.put("mail.smtp.port", "587");
        properties.put("mail.smtp.auth", "true");
        properties.put("mail.smtp.starttls.enable", "true");


        // Step 2: Gmail Authentication

        String senderEmail = System.getenv("CRAVEKART_EMAIL");
        String appPassword = System.getenv("CRAVEKART_APP_PASSWORD");

        if (senderEmail == null || appPassword == null) {
            throw new IllegalStateException(
                "Please configure CRAVEKART_EMAIL and CRAVEKART_APP_PASSWORD."
            );
        }

        Session session = Session.getInstance(
            properties,
            new Authenticator() {

                @Override
                protected PasswordAuthentication getPasswordAuthentication() {

                    return new PasswordAuthentication(
                        senderEmail,
                        appPassword.replace(" ", "")
                    );
                }
            }
        );


        // Step 3: Create and Send Email

        try {

            MimeMessage message = new MimeMessage(session);

            message.setFrom(new InternetAddress(senderEmail));

            message.setRecipients(
                Message.RecipientType.TO,
                InternetAddress.parse(recipientEmail)
            );

            message.setSubject(subject, "UTF-8");

            message.setContent(
                emailContent,
                "text/html; charset=UTF-8"
            );

            Transport.send(message);

            System.out.println("Email sent successfully!");

        } catch (Exception e) {

            System.out.println("Failed to send email.");
            e.printStackTrace();

        }

    }

}
