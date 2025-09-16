package org.example.entity;

import jakarta.persistence.*;
import lombok.Data;
import org.example.entity.abs.AbsEntity;
import org.example.entity.enums.JobStatus;

import java.time.LocalDateTime;

@Entity
@Data
public class Job extends AbsEntity {
    private String title;
    private String description;
    private Integer salary;
    private String location;
    private String jobType;
    private String skill;
    private String experience;
    @Column(name = "job_status")
    @Enumerated(value = EnumType.STRING)
    private JobStatus jobStatus = JobStatus.ACTIVE;
    @Column(name = "created_at")
    private LocalDateTime createdAt = LocalDateTime.now();
    @ManyToOne
    private User company;
}
