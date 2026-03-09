package com.deloitte.flight.service;

import com.deloitte.flight.model.Booking;
import com.itextpdf.text.Document;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfWriter;
import org.springframework.stereotype.Service;

import java.io.FileOutputStream;
import java.io.File;

@Service
public class PdfServiceImpl implements PdfService {

    @Override
    public String generateTicketPdf(Booking booking, String passengerName) {
        String filePath = System.getProperty("java.io.tmpdir") + File.separator + booking.getPnr() + "_Ticket.pdf";

        try {
            Document document = new Document();
            PdfWriter.getInstance(document, new FileOutputStream(filePath));
            document.open();

            document.add(new Paragraph("================ FluxAir E-Ticket ================"));
            document.add(new Paragraph("PNR: " + booking.getPnr()));
            document.add(new Paragraph("Passenger: " + passengerName));
            document.add(new Paragraph("Flight No: " + booking.getFlightNo()));
            document.add(new Paragraph("Journey Date: " + booking.getJourneyDate()));
            document.add(new Paragraph("Status: " + booking.getStatus()));
            document.add(new Paragraph("=================================================="));

            document.close();
            return filePath;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
