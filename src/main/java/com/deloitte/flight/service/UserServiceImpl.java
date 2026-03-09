package com.deloitte.flight.service;

import com.deloitte.flight.dao.UserDao;
import com.deloitte.flight.exception.InvalidCredentialsException;
import com.deloitte.flight.exception.UserAlreadyExistsException;
import com.deloitte.flight.exception.UserNotFoundException;
import com.deloitte.flight.model.User;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDao userDao;

    @Override
    public void registerUser(User user) {
        if (userDao.existsByEmail(user.getEmail())) {
            throw new UserAlreadyExistsException("User with email " + user.getEmail() + " already exists.");
        }
        try {
            userDao.registerUser(user);
        } catch (DuplicateKeyException ex) {
            throw new UserAlreadyExistsException("User with email " + user.getEmail() + " already exists.");
        }
    }

    @Override
    public User login(String email, String password) {
        User user = userDao.login(email, password);
        if (user == null) {
            throw new InvalidCredentialsException("Invalid credentials. Please try again.");
        }
        return user;
    }

    @Override
    public User getUserByEmail(String email) {
        User user = userDao.findByEmail(email);
        if (user == null) {
            throw new UserNotFoundException("User account not found for email: " + email);
        }
        return user;
    }

    @Override
    public long getRegisteredUserCount() {
        return userDao.countRegisteredUsers();
    }
}
