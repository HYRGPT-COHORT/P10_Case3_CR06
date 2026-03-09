package com.deloitte.flight.test.service;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import com.deloitte.flight.dao.UserDao;
import com.deloitte.flight.exception.InvalidCredentialsException;
import com.deloitte.flight.exception.UserAlreadyExistsException;
import com.deloitte.flight.exception.UserNotFoundException;
import com.deloitte.flight.model.User;
import com.deloitte.flight.service.UserServiceImpl;

@ExtendWith(MockitoExtension.class)
class UserServiceImplTest {

    @Mock
    private UserDao userDao;

    @InjectMocks
    private UserServiceImpl userService;

    @Test
    void registerUser_whenEmailAlreadyExists_throwsUserAlreadyExistsException() {
        User user = new User();
        user.setEmail("john@email.com");

        when(userDao.existsByEmail("john@email.com")).thenReturn(true);

        assertThrows(UserAlreadyExistsException.class, () -> userService.registerUser(user));
    }

    @Test
    void login_whenCredentialsInvalid_throwsInvalidCredentialsException() {
        when(userDao.login("john@email.com", "wrong")).thenReturn(null);

        assertThrows(InvalidCredentialsException.class,
                () -> userService.login("john@email.com", "wrong"));
    }

    @Test
    void getUserByEmail_whenFound_returnsUser() {
        User user = new User();
        user.setEmail("john@email.com");
        when(userDao.findByEmail("john@email.com")).thenReturn(user);

        User found = userService.getUserByEmail("john@email.com");
        assertNotNull(found);
        assertEquals("john@email.com", found.getEmail());
    }

    @Test
    void getUserByEmail_whenMissing_throwsUserNotFoundException() {
        when(userDao.findByEmail("missing@email.com")).thenReturn(null);

        assertThrows(UserNotFoundException.class,
                () -> userService.getUserByEmail("missing@email.com"));
    }

    @Test
    void getRegisteredUserCount_delegatesToDao() {
        when(userDao.countRegisteredUsers()).thenReturn(10L);

        long count = userService.getRegisteredUserCount();

        assertEquals(10L, count);
        verify(userDao).countRegisteredUsers();
    }
}
