package com.deloitte.flight.service;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.deloitte.flight.dao.BookingDao;
import com.deloitte.flight.dao.FlightDao;
import com.deloitte.flight.dao.TicketDao;
import com.deloitte.flight.exception.BookingFailedException;
import com.deloitte.flight.exception.SeatNotAvailableException;
import com.deloitte.flight.model.Booking;
import com.deloitte.flight.model.Ticket;

@Service
public class BookingServiceImpl implements BookingService {

    @Autowired
    private BookingDao bookingDao;

    @Autowired
    private TicketDao ticketDao;

    @Autowired
    private FlightDao flightDao;

    @Override
    public String generatePnr() {
        return "PNR" + UUID.randomUUID().toString().substring(0, 6).toUpperCase();
    }

    @Override
    @Transactional
    public void confirmBooking(Booking booking, List<Ticket> tickets) {
        try {
            int updated = flightDao.deductSeatCapacity(booking.getFlightNo(), booking.getSeats());
            if (updated == 0) {
                throw new SeatNotAvailableException(booking.getFlightNo(), 0);
            }

            bookingDao.addBooking(booking);
            for (Ticket ticket : tickets) {
                ticketDao.addTicket(ticket);
            }
        } catch (Exception e) {
            if (e instanceof SeatNotAvailableException) {
                throw (SeatNotAvailableException) e;
            }
            throw new BookingFailedException("Failed to confirm booking: " + e.getMessage());
        }
    }

    @Override
    public Booking getBookingDetails(String pnr) {
        return bookingDao.getBookingByPnr(pnr);
    }

    @Override
    public List<Booking> getUserBookings(String email) {
        return bookingDao.getBookingsByUserEmail(email);
    }

    @Override
    public long getTotalBookingCount() {
        return bookingDao.countAllBookings();
    }

    @Override
    public long getActiveBookingCount(LocalDate today) {
        return bookingDao.countActiveBookings(today);
    }

    @Override
    public List<Ticket> getTicketsByPnr(String pnr) {
        return ticketDao.getTicketsByPnr(pnr);
    }

    @Override
    @Transactional
    public void cancelBooking(String pnr) {
        Booking booking = bookingDao.getBookingByPnr(pnr);
        if (booking != null && "CONFIRMED".equals(booking.getStatus())) {
            bookingDao.updateBookingStatus(pnr, "CANCELLED");
            // Add back the seats
            flightDao.updateSeatCapacity(booking.getFlightNo(), -booking.getSeats());
        }
    }
}