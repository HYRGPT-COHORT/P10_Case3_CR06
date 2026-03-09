package com.deloitte.flight.dao;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.env.Environment;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.deloitte.flight.model.User;

@Repository
public class UserDaoImpl implements UserDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Autowired
    private Environment env;

    @Override
    public void registerUser(User user) {
        String sql = q("user.register");
        jdbcTemplate.update(sql, user.getName(), user.getEmail(), user.getPassword(), user.getPhone(), "USER");
    }

    @Override
    public User login(String email, String password) {
        String sql = q("user.login");
        try {
            return jdbcTemplate.queryForObject(sql, new UserRowMapper(), email, password);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    @Override
    public User findByEmail(String email) {
        String sql = q("user.findByEmail");
        try {
            return jdbcTemplate.queryForObject(sql, new UserRowMapper(), email);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    @Override
    public boolean existsByEmail(String email) {
        String sql = q("user.existsByEmail");
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, email);
        return count != null && count > 0;
    }

    @Override
    public long countRegisteredUsers() {
        String sql = q("user.countRegistered");
        Long count = jdbcTemplate.queryForObject(sql, Long.class);
        return count == null ? 0L : count;
    }

    private String q(String key) {
        String sql = env.getProperty(key);
        if (sql == null || sql.isBlank()) {
            throw new IllegalStateException("Missing SQL key in query.properties: " + key);
        }
        return sql;
    }

    private static class UserRowMapper implements RowMapper<User> {
        @Override
        public User mapRow(ResultSet rs, int rowNum) throws SQLException {
            User user = new User();
            user.setId(rs.getLong("id"));
            user.setName(rs.getString("name"));
            user.setEmail(rs.getString("email"));
            user.setPassword(rs.getString("password"));
            user.setPhone(rs.getString("phone"));
            user.setRole(rs.getString("role"));
            return user;
        }
    }
}
