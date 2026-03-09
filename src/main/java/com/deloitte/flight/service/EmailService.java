package com.deloitte.flight.service;

import com.deloitte.flight.model.Booking;

public interface EmailService {
    void sendBookingConfirmation(String toEmail, Booking booking);

    void sendTicketPdf(String toEmail, String filePath);
}
