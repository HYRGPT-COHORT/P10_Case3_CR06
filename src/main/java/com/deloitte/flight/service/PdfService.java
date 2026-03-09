package com.deloitte.flight.service;

import com.deloitte.flight.model.Booking;

public interface PdfService {
    String generateTicketPdf(Booking booking, String passengerName);
}
