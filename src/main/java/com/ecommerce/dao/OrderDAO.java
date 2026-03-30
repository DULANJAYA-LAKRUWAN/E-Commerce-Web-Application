package com.ecommerce.dao;

import com.ecommerce.model.Order;
import com.ecommerce.model.User;
import com.ecommerce.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class OrderDAO {
    public void saveOrder(Order order) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.save(order);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        }
    }

    public Order getOrderById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Order.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public java.util.List<Order> getOrdersByUser(User user) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            // --- DISTINCTION UPGRADE: Using JOIN FETCH to prevent LazyInitializationException ---
            org.hibernate.query.Query<Order> query = session.createQuery(
                "select distinct o from Order o left join fetch o.items where o.user.id = :userId order by o.orderDate desc", 
                Order.class
            );
            query.setParameter("userId", user.getId());
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public java.util.List<Order> getAllOrders() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            org.hibernate.query.Query<Order> query = session.createQuery(
                "select distinct o from Order o left join fetch o.items order by o.orderDate desc", 
                Order.class
            );
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
