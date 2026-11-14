package model;

import java.util.Date;

public class User {
    private int id;
    private String username;
    private String password;
    private String fullName;
    private String email;
    private Date dateOfBirth;
    private Date registrationDate;
    private Address[] listAddress;
    private PhoneNumber[] listPhoneNumber;

    public User() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public Date getDateOfBirth() {
        return dateOfBirth;
    }

    public void setDateOfBirth(Date dateOfBirth) {
        this.dateOfBirth = dateOfBirth;
    }

    public Date getRegistrationDate() {
        return registrationDate;
    }

    public void setRegistrationDate(Date registrationDate) {
        this.registrationDate = registrationDate;
    }

    public Address[] getListAddress() {
        return listAddress;
    }

    public void setListAddress(Address[] listAddress) {
        this.listAddress = listAddress;
    }

    public PhoneNumber[] getListPhoneNumber() {
        return listPhoneNumber;
    }

    public void setListPhoneNumber(PhoneNumber[] listPhoneNumber) {
        this.listPhoneNumber = listPhoneNumber;
    }
}
