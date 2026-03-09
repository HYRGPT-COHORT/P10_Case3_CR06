package com.deloitte.flight.test.service;

import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.time.LocalDate;
import java.util.List;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import com.deloitte.flight.dao.BookingDao;
import com.deloitte.flight.dao.FlightDao;
import com.deloitte.flight.dao.TicketDao;
import com.deloitte.flight.exception.SeatNotAvailableException;
import com.deloitte.flight.model.Booking;
import com.deloitte.flight.model.Ticket;
import com.deloitte.flight.service.BookingServiceImpl;

@ExtendWith(MockitoExtension.class)
class BookingServiceImplTest {

    @Mock
    private BookingDao bookingDao;

    @Mock
    private TicketDao ticketDao;

    @Mock
    private FlightDao flightDao;

    @InjectMocks
    private BookingServiceImpl bookingService;

    @Test
    void confirmBooking_whenNoSeatAvailable_throwsSeatNotAvailableException() {
        Booking booking = new Booking();
        booking.setFlightNo("AI-101");
        booking.setSeats(2);

        when(flightDao.deductSeatCapacity("AI-101", 2)).thenReturn(0);

        assertThrows(SeatNotAvailableException.class,
                () -> bookingService.confirmBooking(booking, List.of()));
        verify(bookingDao, never()).addBooking(booking);
    }

    @Test
    void confirmBooking_whenSeatAvailable_savesBookingAndTickets() {
        Booking booking = new Booking();
        booking.setFlightNo("AI-101");
        booking.setSeats(1);

        Ticket t1 = new Ticket();
        when(flightDao.deductSeatCapacity("AI-101", 1)).thenReturn(1);

        assertDoesNotThrow(() -> bookingService.confirmBooking(booking, List.of(t1)));
        verify(bookingDao).addBooking(booking);
        verify(ticketDao).addTicket(t1);
    }

    @Test
    void cancelBooking_whenConfirmed_updatesStatusAndReleasesSeats() {
        Booking booking = new Booking();
        booking.setPnr("PNR123");
        booking.setStatus("CONFIRMED");
        booking.setFlightNo("AI-101");
        booking.setSeats(3);
        booking.setJourneyDate(LocalDate.now().plusDays(2));

        when(bookingDao.getBookingByPnr("PNR123")).thenReturn(booking);

        bookingService.cancelBooking("PNR123");

        verify(bookingDao).updateBookingStatus("PNR123", "CANCELLED");
        verify(flightDao).updateSeatCapacity("AI-101", -3);
    }
}
