package org.example.dao;

import jakarta.persistence.EntityManager;
import org.example.entity.Job;
import org.example.entity.User;
import org.example.entity.enums.JobStatus;
import org.example.entity.enums.Role;

import java.util.List;

import static org.example.db.DBConnection.getEntityManager;

public enum JobDAO {

    JOB_DAO;

    public void save(Job job) {
        EntityManager entityManager = getEntityManager();
        entityManager.getTransaction().begin();

        if (job.getId() == null) {
            entityManager.persist(job);
        } else entityManager.merge(job);
        entityManager.getTransaction().commit();
        entityManager.close();
    }

    public List<Job> findAllByCompanyEmail(Long id) {
        EntityManager entityManager = getEntityManager();
        List<Job> jobs = entityManager.createQuery("select j from Job j where j.company.id = :id", Job.class)
                .setParameter("id", id)
                .getResultList();
        entityManager.close();
        return jobs;
    }

    public Job find(long id) {
        EntityManager entityManager = getEntityManager();
        Job job = entityManager.find(Job.class, id);
        entityManager.close();
        return job;
    }

    public List<User> findAll() {
        EntityManager entityManager = getEntityManager();
        List<User> users = entityManager.createQuery(
                        "select distinct u from User u " +
                                "join fetch u.jobs j " +
                                "where u.role = :role and j.jobStatus = :active", User.class)
                .setParameter("role", Role.COMPANY)
                .setParameter("active", JobStatus.ACTIVE)
                .getResultList();
        entityManager.close();
        return users;
    }


    public List<Job> search(String job) {
        EntityManager entityManager = getEntityManager();

        List<Job> jobs = entityManager.createQuery(
                        "SELECT j FROM Job j " +
                                "WHERE j.jobStatus = :status AND " +
                                "(LOWER(j.title) LIKE :job OR LOWER(j.company.name) LIKE :job or lower (j.location ) like :job)", Job.class)
                .setParameter("status", JobStatus.ACTIVE)
                .setParameter("job", "%" + job.toLowerCase() + "%")
                .setParameter("job", "%" + job.toLowerCase() + "%")
                .setParameter("job", "%" + job.toLowerCase() + "%")
                .getResultList();

        entityManager.close();
        return jobs;
    }

}
