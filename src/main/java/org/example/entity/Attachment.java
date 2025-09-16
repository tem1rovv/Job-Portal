package org.example.entity;


import jakarta.persistence.*;
import lombok.Data;
import org.example.entity.abs.AbsEntity;

import java.util.UUID;

@Data
@Entity
public class Attachment {
    @Id
    private String id = UUID.randomUUID().toString();
    @Column(name = "file_name")
    private String fileName;
    private String location;
    private String extension;
    @OneToOne
    private User user;

}
