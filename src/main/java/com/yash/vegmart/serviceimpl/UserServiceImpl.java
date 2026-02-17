package com.yash.vegmart.serviceimpl;

import com.yash.vegmart.dao.UserDAO;
import com.yash.vegmart.model.User;
import com.yash.vegmart.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDAO userDAO;

    @Override
    public Integer registerUser(User user) {
        return userDAO.save(user);
    }

    @Override
    public boolean emailExists(String email) {
        return userDAO.emailExists(email);
    }

    @Override
    public User loginUser(String email, String password) {
        return userDAO.validateUser(email, password);
    }

    @Override
    public List<User> getAllUsers() {
        return userDAO.getAllUsers();
    }

    @Override
    public boolean deleteUser(int uid) {
        return userDAO.deleteUser(uid);
    }

    @Override
    public boolean updateUser(User user) {
        return userDAO.updateUser(user);
    }

    @Override
    public boolean deleteAdmin(int adminId) {
        return userDAO.deleteAdmin(adminId);
    }

    @Override
    public User getUserById(int adminId) {
        return userDAO.getUserById(adminId);
    }
}
