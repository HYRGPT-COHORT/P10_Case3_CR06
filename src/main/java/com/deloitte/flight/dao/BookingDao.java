package com.deloitte.flight.dao;

import com.deloitte.flight.model.Booking;

import java.time.LocalDate;
import java.util.List;

public interface BookingDao {
    Long addBooking(Booking booking);

    Booking getBookingByPnr(String pnr);

    List<Booking> getBookingsByUserEmail(String userEmail);

    long countAllBookings();

    long countActiveBookings(LocalDate today);

    void updateBookingStatus(String pnr, String status);
}
