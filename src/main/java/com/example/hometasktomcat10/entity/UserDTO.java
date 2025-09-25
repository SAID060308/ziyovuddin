package com.example.hometasktomcat10.entity;

import jakarta.persistence.Entity;
import jakarta.servlet.http.HttpServletRequest;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class UserDTO {
    private Integer id;
    private String firstName;
    private String lastName;
    private String email;
    private String password;
    private String verifyCode;
    public UserDTO(HttpServletRequest request , String verifyCode) {
        this.firstName = request.getParameter("firstName");
        this.lastName = request.getParameter("lastName");
        this.email = request.getParameter("email");
        this.password = request.getParameter("password");
        this.verifyCode = verifyCode;
    }
}
