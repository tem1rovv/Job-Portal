package org.example.db;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class DBConnection {
    private static final EntityManagerFactory entityManagerFactory = Persistence.createEntityManagerFactory("postgres_test_hibernate");

    public static EntityManager getEntityManager(){
        return entityManagerFactory.createEntityManager();
    }
}
