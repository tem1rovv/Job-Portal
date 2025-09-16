package org.example.entity;

import jakarta.persistence.*;
import lombok.Data;
import org.example.entity.abs.AbsEntity;
import org.example.entity.enums.Role;
import org.example.entity.enums.UserStatus;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Data
@Entity
@Table(name = "users")
public class User extends AbsEntity {
    private String name;

    @Column(unique = true,nullable = false)
    private String email;
    private String password;

    @Column(name = "phone_number")
    private String phoneNumber;
    private String description;
    private String address;
    @Enumerated(EnumType.STRING)
    private Role role = Role.USER;
    @Column(name = "birth_date")
    private String birthDate;
    @Column(name = "profile_image")
    private String profileImage = "default.png";
    @Column(name = "created_at")
    private LocalDateTime createdAt = LocalDateTime.now();
    @Enumerated(EnumType.STRING)
    private UserStatus userStatus = UserStatus.ACTIVE;


    @OneToMany(mappedBy = "company" , cascade = CascadeType.ALL, fetch =  FetchType.EAGER)
    private List<Job> jobs = new ArrayList<>();
}
