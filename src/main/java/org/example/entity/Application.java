package org.example.entity;

import jakarta.persistence.*;
import lombok.Data;
import org.example.entity.abs.AbsEntity;
import org.example.entity.enums.ApplyStatus;

import java.time.LocalDateTime;

@Data
@Entity
public class Application extends AbsEntity {
    @ManyToOne
    private Job job;
    @ManyToOne
    private User user;
    @Enumerated(EnumType.STRING)
    private ApplyStatus applyStatus = ApplyStatus.APPLIED;
    private LocalDateTime date = LocalDateTime.now();

}
