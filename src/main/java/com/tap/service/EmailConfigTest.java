
package com.tap.service;

public class EmailConfigTest {

    public static void main(String[] args) {

        String email = System.getenv("CRAVEKART_EMAIL");

        String password = System.getenv("CRAVEKART_APP_PASSWORD");

        if (email != null && !email.isEmpty()
                && password != null && !password.isEmpty()) {

            System.out.println("Gmail configuration successful!");

        } else {

            System.out.println("Gmail configuration missing!");
        }
    }
}
