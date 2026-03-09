package com.deloitte.flight.dao;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.env.Environment;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.deloitte.flight.model.Booking;

@Repository
public class BookingDaoImpl implements BookingDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Autowired
    private Environment env;

    @Override
    public Long addBooking(Booking booking) {
        String sql = q("booking.add");
        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, new String[] { "bookingId" });
            ps.setDate(1, Date.valueOf(booking.getBookingDate()));
            ps.setDate(2, Date.valueOf(booking.getJourneyDate()));
            ps.setInt(3, booking.getSeats());
            ps.setDouble(4, booking.getTotalPrice());
            ps.setString(5, booking.getStatus());
            ps.setString(6, booking.getFlightNo());
            ps.setString(7, booking.getUserEmail());
            ps.setString(8, booking.getPnr());
            return ps;
        }, keyHolder);

        return keyHolder.getKey().longValue();
    }

    @Override
    public Booking getBookingByPnr(String pnr) {
        String sql = q("booking.getByPnr");
        List<Booking> bookings = jdbcTemplate.query(sql, new BookingRowMapper(), pnr);
        return bookings.isEmpty() ? null : bookings.get(0);
    }

    @Override
    public List<Booking> getBookingsByUserEmail(String userEmail) {
        String sql = q("booking.getByUserEmail");
        return jdbcTemplate.query(sql, new BookingRowMapper(), userEmail);
    }

    @Override
    public long countAllBookings() {
        Long count = jdbcTemplate.queryForObject(q("booking.countAll"), Long.class);
        return count == null ? 0L : count;
    }

    @Override
    public long countActiveBookings(LocalDate today) {
        String sql = q("booking.countActive");
        Long count = jdbcTemplate.queryForObject(sql, Long.class, Date.valueOf(today));
        return count == null ? 0L : count;
    }

    @Override
    public void updateBookingStatus(String pnr, String status) {
        String sql = q("booking.updateStatus");
        jdbcTemplate.update(sql, status, pnr);
    }

    private String q(String key) {
        String sql = env.getProperty(key);
        if (sql == null || sql.isBlank()) {
            throw new IllegalStateException("Missing SQL key in query.properties: " + key);
        }
        return sql;
    }

    private static class BookingRowMapper implements RowMapper<Booking> {
        @Override
        public Booking mapRow(ResultSet rs, int rowNum) throws SQLException {
            Booking booking = new Booking();
            booking.setBookingId(rs.getLong("bookingId"));
            if (rs.getDate("bookingDate") != null)
                booking.setBookingDate(rs.getDate("bookingDate").toLocalDate());
            if (rs.getDate("journeyDate") != null)
                booking.setJourneyDate(rs.getDate("journeyDate").toLocalDate());
            booking.setSeats(rs.getInt("seats"));
            booking.setTotalPrice(rs.getDouble("totalPrice"));
            booking.setStatus(rs.getString("status"));
            booking.setFlightNo(rs.getString("flightNo"));
            booking.setUserEmail(rs.getString("userEmail"));
            booking.setPnr(rs.getString("pnr"));
            return booking;
        }
    }
}
