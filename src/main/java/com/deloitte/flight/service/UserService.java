package com.deloitte.flight.service;

import com.deloitte.flight.model.User;

public interface UserService {
    void registerUser(User user);

    User login(String email, String password);

    User getUserByEmail(String email);

    long getRegisteredUserCount();
}
