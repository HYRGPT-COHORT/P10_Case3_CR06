package com.deloitte.flight.dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.env.Environment;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.deloitte.flight.model.Ticket;

@Repository
public class TicketDaoImpl implements TicketDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Autowired
    private Environment env;

    @Override
    public void addTicket(Ticket ticket) {
        String sql = q("ticket.add");
        jdbcTemplate.update(sql, ticket.getPnrNo(), ticket.getPassengerFirstName(), ticket.getPassengerLastName(),
            ticket.getAge(), ticket.getGender(), ticket.getPassport(), ticket.getEmail(), ticket.getFlightNo(), ticket.getStatus());
    }

    @Override
    public List<Ticket> getTicketsByPnr(String pnrNo) {
        String sql = q("ticket.getByPnr");
        return jdbcTemplate.query(sql, new TicketRowMapper(), pnrNo);
    }

    private String q(String key) {
        String sql = env.getProperty(key);
        if (sql == null || sql.isBlank()) {
            throw new IllegalStateException("Missing SQL key in query.properties: " + key);
        }
        return sql;
    }

    private static class TicketRowMapper implements RowMapper<Ticket> {
        @Override
        public Ticket mapRow(ResultSet rs, int rowNum) throws SQLException {
            Ticket ticket = new Ticket();
            ticket.setId(rs.getLong("id"));
            ticket.setPnrNo(rs.getString("pnrNo"));
            ticket.setPassengerFirstName(rs.getString("passengerFirstName"));
            ticket.setPassengerLastName(rs.getString("passengerLastName"));
            ticket.setAge((Integer) rs.getObject("age"));
            ticket.setGender(rs.getString("gender"));
            ticket.setPassport(rs.getString("passport"));
            ticket.setEmail(rs.getString("email"));
            ticket.setFlightNo(rs.getString("flightNo"));
            ticket.setStatus(rs.getString("status"));
            return ticket;
        }
    }
}
