package org.example.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import org.example.entity.Attachment;

import javax.crypto.spec.OAEPParameterSpec;

import java.util.Optional;

import static org.example.db.DBConnection.getEntityManager;

public enum AttachmentDAO {
    ATTACHMENT_DAO;

    public Optional<Attachment> findAttachmentByUserId(long id){
        EntityManager em = getEntityManager();
        Attachment attachment = null;
        try {
            attachment = em.createQuery(
                            "select a from Attachment a where a.user.id = :id", Attachment.class)
                    .setParameter("id", id)
                    .getSingleResult();
        } catch (NoResultException e) {

        } finally {
            em.close();
        }
        return Optional.ofNullable(attachment);
    }

    public void save(Attachment attachment) {
        EntityManager entityManager = getEntityManager();
        entityManager.getTransaction().begin();
        entityManager.persist(attachment);
        entityManager.getTransaction().commit();
        entityManager.close();
    }

    public void remove(String id) {
        EntityManager entityManager = getEntityManager();
        entityManager.getTransaction().begin();
        Attachment attachment = entityManager.find(Attachment.class, id);
        entityManager.remove(attachment);
        entityManager.getTransaction().commit();
        entityManager.close();
    }
}
