package com.yash.vegmart.daoimpl;

import com.yash.vegmart.dao.UserDAO;
import com.yash.vegmart.model.User;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class UserDAOImpl implements UserDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public Integer save(User user) {
        return (Integer) sessionFactory
                .getCurrentSession()
                .save(user);
    }

    @Override
    public boolean emailExists(String email) {
        User user = sessionFactory.getCurrentSession()
                .createQuery("FROM User WHERE email = :email", User.class)
                .setParameter("email", email)
                .uniqueResult();
        return user != null;
    }

    @Override
    public User validateUser(String email, String pass) {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM User WHERE email = :em AND password = :pw", User.class)
                .setParameter("em", email)
                .setParameter("pw", pass)
                .uniqueResult();
    }

    @Override
    public List<User> getAllUsers() {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM User", User.class)
                .list();
    }

    @Override
    public boolean deleteUser(int uid) {
        User user = sessionFactory.getCurrentSession().get(User.class, uid);
        if (user != null && "normal".equals(user.getUserType())) {
            sessionFactory.getCurrentSession().delete(user);
            return true;
        }
        return false;
    }

    @Override
    public boolean updateUser(User user) {
        sessionFactory.getCurrentSession().update(user);
        return true;
    }

    @Override
    public User getUserById(int id) {
        return sessionFactory.getCurrentSession().get(User.class, id);
    }

    @Override
    public boolean deleteAdmin(int adminId) {
        User u = sessionFactory.getCurrentSession().get(User.class, adminId);
        if (u != null && "admin".equals(u.getUserType())
                && !u.getEmail().equals("palakjain88277@gmail.com")) {
            sessionFactory.getCurrentSession().delete(u);
            return true;
        }
        return false;
    }
}
