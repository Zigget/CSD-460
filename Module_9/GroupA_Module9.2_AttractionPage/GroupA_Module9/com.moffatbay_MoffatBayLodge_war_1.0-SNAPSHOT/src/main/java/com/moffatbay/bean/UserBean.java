package com.moffatbay.bean;

import java.io.Serializable;
import java.sql.Timestamp;

public class UserBean implements Serializable {

    private static final long serialVersionUID = 1L;

    // User Properties
    private int userId;
    private String firstName;
    private String lastName;
    private String email;
    private String phoneNumber;
    private String passwordHash;
    private String rememberToken;
    private String resetToken;
    private Timestamp createdAt;

    // Default Constructor
    public UserBean() {
    }

    // Full Constructor
    public UserBean(
            int userId,
            String firstName,
            String lastName,
            String email,
            String phoneNumber,
            String passwordHash,
            String rememberToken,
            String resetToken,
            Timestamp createdAt) {

        this.userId = userId;
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.phoneNumber = phoneNumber;
        this.passwordHash = passwordHash;
        this.rememberToken = rememberToken;
        this.resetToken = resetToken;
        this.createdAt = createdAt;
    }

    // =========================
    // ID Getters and Setters
    // =========================

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    /*
     * Compatibility methods for database schema.
     * Database uses customer_id.
     * Existing code may use customerId.
     */
    public int getCustomerId() {
        return userId;
    }

    public void setCustomerId(int customerId) {
        this.userId = customerId;
    }

    // =========================
    // First Name
    // =========================

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    // =========================
    // Last Name
    // =========================

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    // =========================
    // Email
    // =========================

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    // =========================
    // Phone Number
    // =========================

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    // =========================
    // Password Hash
    // =========================

    public String getPasswordHash() {
        return passwordHash;
    }

    public void setPasswordHash(String passwordHash) {
        this.passwordHash = passwordHash;
    }

    // =========================
    // Remember Token
    // =========================

    public String getRememberToken() {
        return rememberToken;
    }

    public void setRememberToken(String rememberToken) {
        this.rememberToken = rememberToken;
    }

    // =========================
    // Reset Token
    // =========================

    public String getResetToken() {
        return resetToken;
    }

    public void setResetToken(String resetToken) {
        this.resetToken = resetToken;
    }

    // =========================
    // Created Timestamp
    // =========================

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    // =========================
    // Utility Methods
    // =========================

    public String getFullName() {

        String first =
                firstName == null ? "" : firstName.trim();

        String last =
                lastName == null ? "" : lastName.trim();

        return (first + " " + last).trim();
    }

    @Override
    public String toString() {

        return "UserBean{"
                + "userId=" + userId
                + ", firstName='" + firstName + '\''
                + ", lastName='" + lastName + '\''
                + ", email='" + email + '\''
                + ", phoneNumber='" + phoneNumber + '\''
                + ", createdAt=" + createdAt
                + '}';
    }
}