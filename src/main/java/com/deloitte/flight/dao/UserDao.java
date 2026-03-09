package com.deloitte.flight.dao;

import com.deloitte.flight.model.User;

public interface UserDao {
    void registerUser(User user);

    User login(String email, String password);

    User findByEmail(String email);

    boolean existsByEmail(String email);

    long countRegisteredUsers();
}

