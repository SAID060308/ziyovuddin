package com.example.hometasktomcat10.utils;

import com.example.hometasktomcat10.entity.Book;
import com.example.hometasktomcat10.entity.Status;
import com.example.hometasktomcat10.entity.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

import static com.example.hometasktomcat10.config.MyListener.EMF;

public class UserService {
    public static void setStatusToIn(Integer id) {
        try (
                EntityManager entityManager = EMF.createEntityManager()
        ) {
            EntityTransaction transaction = entityManager.getTransaction();
            transaction.begin();
            User user = entityManager.find(User.class, id);
            if (user.getStatus() == null || user.getStatus() == Status.OUT) {
                user.setStatus(Status.IN);
            }
            entityManager.merge(user);
            transaction.commit();
        }
    }

    public static void saveUser(User user) {
        try (
                EntityManager entityManager = EMF.createEntityManager();
        ) {
            EntityTransaction transaction = entityManager.getTransaction();
            transaction.begin();
            entityManager.persist(user);
            transaction.commit();
        }
    }


    public static void setStatusToOut(Integer id) {
        try (
                EntityManager entityManager = EMF.createEntityManager()
        ) {
            EntityTransaction transaction = entityManager.getTransaction();
            transaction.begin();
            User user = entityManager.find(User.class, id);
            if (user.getStatus() == null || user.getStatus() == Status.IN) {
                user.setStatus(Status.OUT);
            }
            entityManager.merge(user);
            transaction.commit();
        }
    }

    public static void setBook(Integer bookId, Integer userId) {
        try (
                EntityManager entityManager = EMF.createEntityManager()
        ) {
            EntityTransaction transaction = entityManager.getTransaction();
            transaction.begin();
            User user = entityManager.find(User.class, userId);
            Book book = entityManager.find(Book.class, bookId);
            user.setBook(book);
            entityManager.merge(user);
            transaction.commit();
        }
    }

    public static void BookTake(Integer userId) {
        try (
                EntityManager entityManager = EMF.createEntityManager()
        ) {
            EntityTransaction transaction = entityManager.getTransaction();
            transaction.begin();
            User user = entityManager.find(User.class, userId);
            user.setBook(null);
            entityManager.merge(user);
            transaction.commit();
        }
    }

    public static void DeleteUser(Integer userId) {
        try (
                EntityManager entityManager = EMF.createEntityManager()
        ) {
            entityManager.getTransaction().begin();
            User user = entityManager.find(User.class, userId);
            entityManager.remove(user);
            entityManager.getTransaction().commit();
        }
    }

    public static User findUserByEmail(String email) {

        try (EntityManager entityManager = EMF.createEntityManager()) {
            Long count = entityManager.createQuery("SELECT count(u) FROM User u WHERE u.email = :email", Long.class).setParameter("email", email).getSingleResult();
            if (count == 0) {
                return null;
            }
            return entityManager.createQuery("SELECT u FROM User u WHERE u.email = :email", User.class)
                    .setParameter("email", email)
                    .getSingleResult();
        }
    }

}
