package org.example.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import org.example.entity.Application;
import org.example.entity.Job;
import org.example.entity.User;
import org.example.entity.enums.ApplyStatus;
import org.example.entity.enums.Role;

import java.util.List;
import java.util.Optional;

import static org.example.db.DBConnection.getEntityManager;

public enum ApplicationDAO {
    APPLICATION_DAO;


    public void save(Application application) {
        EntityManager entityManager = getEntityManager();
        try {
            entityManager.getTransaction().begin();

            if (application.getId() == null) {
                entityManager.persist(application);
            } else {
                entityManager.merge(application);
            }

            entityManager.getTransaction().commit();
        } catch (Exception e) {
            if (entityManager.getTransaction().isActive()) {
                entityManager.getTransaction().rollback();
            }
            throw e;
        } finally {
            entityManager.close();
        }
    }

    public List<Job> findAllByApplyStatus(Long id, ApplyStatus applyStatus) {

        EntityManager entityManager = getEntityManager();
        List<Job> jobs = entityManager
                .createQuery("SELECT a.job FROM Application a WHERE a.user.id = :id and a.applyStatus = :applyStatus", Job.class)
                .setParameter("id", id)
                .setParameter("applyStatus", applyStatus)
                .getResultList();
        entityManager.close();
        return jobs;
    }

    public List<Job> finAll(Long id) {
        EntityManager entityManager = getEntityManager();
        List<Job> jobs = entityManager
                .createQuery("SELECT a.job FROM Application a WHERE a.user.id = :id", Job.class)
                .setParameter("id", id)
                .getResultList();
        entityManager.close();
        return jobs;

    }


    public List<User> findAllUserByJob(Long id) {

        EntityManager entityManager = getEntityManager();
        List<User> users = entityManager.createQuery("select a.user from Application a where a.user.role = :role and a.job.id = :id", User.class)
                .setParameter("id", id)
                .setParameter("role", Role.USER)
                .getResultList();
        entityManager.close();
        return  users;
    }

    public Optional<Application> find(Long uId, long jId) {
        EntityManager em = getEntityManager();
        try {
            return Optional.ofNullable(em.createQuery(
                            "select a from Application a where a.user.id = :uId and a.job.id = :jId ", Application.class)
                    .setParameter("uId", uId)
                    .setParameter("jId", jId)
                    .getResultList().getFirst());
        } catch (NoResultException e) {
            return Optional.empty();
        } finally {
            em.close();
        }
    }
}
