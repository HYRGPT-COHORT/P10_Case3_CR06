package com.deloitte.flight.test.dao;

import static org.junit.jupiter.api.Assertions.assertNotNull;

import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import org.springframework.jdbc.core.JdbcTemplate;

import com.deloitte.flight.dao.UserDao;
import com.deloitte.flight.model.User;
import com.deloitte.flight.test.config.TestConfig;

class UserDaoIntegrationTest {

    private static AnnotationConfigApplicationContext context;
    private static UserDao userDao;
    private static JdbcTemplate jdbcTemplate;

    @BeforeAll
    static void setUp() {
        context = new AnnotationConfigApplicationContext(TestConfig.class);
        userDao = context.getBean(UserDao.class);
        jdbcTemplate = context.getBean(JdbcTemplate.class);

        jdbcTemplate.execute("DROP TABLE IF EXISTS Users");
        jdbcTemplate.execute("CREATE TABLE Users ("
                + "id BIGINT AUTO_INCREMENT PRIMARY KEY,"
                + "name VARCHAR(100),"
                + "email VARCHAR(100) UNIQUE NOT NULL,"
                + "password VARCHAR(100) NOT NULL,"
                + "phone VARCHAR(20),"
                + "role VARCHAR(20)"
                + ")");
    }

    @Test
    void registerAndLoginUserTest() {
        User user = new User();
        user.setName("John");
        user.setEmail("john@email.com");
        user.setPassword("john123");
        user.setPhone("9999999999");

        userDao.registerUser(user);

        User loggedIn = userDao.login("john@email.com", "john123");
        assertNotNull(loggedIn);
    }

    @AfterAll
    static void tearDown() {
        context.close();
    }
}
