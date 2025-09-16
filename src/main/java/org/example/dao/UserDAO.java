package org.example.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import org.example.entity.User;

import java.util.List;
import java.util.Optional;

import static org.example.db.DBConnection.getEntityManager;

public enum UserDAO {
    USER_DAO;

    public Optional<User> findByEmail(String email) {
        EntityManager entityManager = getEntityManager();
        try {
            User user = entityManager.createQuery(
                            "SELECT u FROM User u WHERE u.email = :email", User.class)
                    .setParameter("email", email)
                    .getSingleResult();
            return Optional.of(user);
        } catch (NoResultException e) {
            entityManager.close();
            return Optional.empty();
        }
    }

    public Optional<User> findById(Long id){
        EntityManager entityManager = getEntityManager();
        User user = entityManager.find(User.class, id);
        entityManager.close();
        return Optional.ofNullable(user);
    }

    public void save(User user) {
        EntityManager entityManager = getEntityManager();
        entityManager.getTransaction().begin();
        if (user.getId() == null)
            entityManager.persist(user);
        else
            entityManager.merge(user);
        entityManager.getTransaction().commit();
        entityManager.close();
    }


    public List<User> findAll() {
        EntityManager entityManager = getEntityManager();
        List<User> users = entityManager.createQuery("select u from User u", User.class).getResultList();
        entityManager.close();
        return users;
    }
}
