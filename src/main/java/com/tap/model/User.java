
package com.tap.model;

import java.sql.Timestamp;

public class User {

    private int userid;
    private String name;
    private String email;
    private String password;
    private String address;
    private String role;
    private String phone;
    private Timestamp createdDate;
    private Timestamp lastLoginDate;

    public User() {

    }

    public User(int userid, String name, String email,
                String password, String address, String role,
                Timestamp createdDate, Timestamp lastLoginDate) {

        super();

        this.userid = userid;
        this.name = name;
        this.email = email;
        this.password = password;
        this.address = address;
        this.role = role;
        this.createdDate = createdDate;
        this.lastLoginDate = lastLoginDate;
    }

    public User(String name, String email, String password,
                String address, String role, Timestamp createdDate,
                Timestamp lastLoginDate) {

        super();

        this.name = name;
        this.email = email;
        this.password = password;
        this.address = address;
        this.role = role;
        this.createdDate = createdDate;
        this.lastLoginDate = lastLoginDate;
    }

    public User(String name, String email, String password,
                String address, String role) {

        super();

        this.name = name;
        this.email = email;
        this.password = password;
        this.address = address;
        this.role = role;
    }

    // Constructor including phone number
    public User(String name, String email, String password,
                String address, String role, String phone) {

        super();

        this.name = name;
        this.email = email;
        this.password = password;
        this.address = address;
        this.role = role;
        this.phone = phone;
    }

    public int getUserId() {
        return userid;
    }

    public void setUserId(int userid) {
        this.userid = userid;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public Timestamp getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(Timestamp createdDate) {
        this.createdDate = createdDate;
    }

    public Timestamp getLastLoginDate() {
        return lastLoginDate;
    }

    public void setLastLoginDate(Timestamp lastLoginDate) {
        this.lastLoginDate = lastLoginDate;
    }

    @Override
    public String toString() {

        return "User [userid=" + userid
                + ", name=" + name
                + ", email=" + email
                + ", password=" + password
                + ", address=" + address
                + ", role=" + role
                + ", phone=" + phone + "]";
    }
}
