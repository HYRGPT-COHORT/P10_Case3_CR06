package com.deloitte.flight.service;

import com.deloitte.flight.model.Booking;
import com.deloitte.flight.model.Ticket;

import java.time.LocalDate;
import java.util.List;

public interface BookingService {
    String generatePnr();

    void confirmBooking(Booking booking, List<Ticket> tickets);
    
    Booking getBookingDetails(String pnr);

    List<Booking> getUserBookings(String email);

    long getTotalBookingCount();

    long getActiveBookingCount(LocalDate today);

    List<Ticket> getTicketsByPnr(String pnr);

    void cancelBooking(String pnr);
    //String generatepnr();
}
