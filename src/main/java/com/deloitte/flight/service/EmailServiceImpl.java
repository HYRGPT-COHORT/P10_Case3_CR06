package com.deloitte.flight.service;

import com.deloitte.flight.model.Booking;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.FileSystemResource;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;

import javax.mail.MessagingException;
import javax.mail.internet.MimeMessage;
import java.io.File;

@Service
public class EmailServiceImpl implements EmailService {

    @Autowired
    private JavaMailSender mailSender;

    @Override
    public void sendBookingConfirmation(String toEmail, Booking booking) {
        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(toEmail);
        message.setSubject("FluxAir Booking Confirmed: " + booking.getPnr());
        message.setText("Dear Customer,\n\nYour flight " + booking.getFlightNo() +
                " is confirmed.\nPNR: " + booking.getPnr() +
                "\nTotal Price: ₹" + booking.getTotalPrice() +
                "\n\nThank you for flying with us!");

        try {
            mailSender.send(message);
        } catch (Exception e) {
            e.printStackTrace(); // Log error but don't break flow
        }
    }

    @Override
    public void sendTicketPdf(String toEmail, String filePath) {
        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true);

            helper.setTo(toEmail);
            helper.setSubject("Your FluxAir E-Ticket");
            helper.setText("Please find your e-ticket attached.");

            FileSystemResource file = new FileSystemResource(new File(filePath));
            helper.addAttachment("FluxAir_Ticket.pdf", file);

            mailSender.send(message);
        } catch (MessagingException e) {
            e.printStackTrace();
        }
    }
}
