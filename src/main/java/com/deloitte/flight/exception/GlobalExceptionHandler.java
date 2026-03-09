
package com.deloitte.flight.exception;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

@ControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(UserAlreadyExistsException.class)
    public String handleUserAlreadyExists(UserAlreadyExistsException ex, Model model) {
        model.addAttribute("error", ex.getMessage());
        return "signup";
    }

    @ExceptionHandler(InvalidCredentialsException.class)
    public String handleInvalidCredentials(InvalidCredentialsException ex, Model model) {
        model.addAttribute("error", ex.getMessage());
        return "login";
    }

    @ExceptionHandler(UserNotFoundException.class)
    public String handleUserNotFound(UserNotFoundException ex, Model model) {
        model.addAttribute("errorTitle", "User Not Found");
        model.addAttribute("errorMessage", ex.getMessage());
        return "error";
    }

    @ExceptionHandler(FlightNotFoundException.class)
    public String handleFlightNotFound(FlightNotFoundException ex, Model model) {
        model.addAttribute("errorTitle", "Flights Not Found");
        model.addAttribute("errorMessage", ex.getMessage());
        return "error";
    }

    @ExceptionHandler(SeatNotAvailableException.class)
    public String handleSeatNotAvailable(SeatNotAvailableException ex) {
        String message = URLEncoder.encode(ex.getMessage(), StandardCharsets.UTF_8);
        String flightNo = URLEncoder.encode(ex.getFlightNo(), StandardCharsets.UTF_8);
        return "redirect:/book?flightNo=" + flightNo + "&error=" + message;
    }

    @ExceptionHandler(BookingFailedException.class)
    public String handleBookingFailed(BookingFailedException ex, Model model) {
        model.addAttribute("errorTitle", "Booking Failed");
        model.addAttribute("errorMessage", ex.getMessage());
        return "error";
    }

    @ExceptionHandler(Exception.class)
    public String handleGenericException(Exception ex, Model model) {
        model.addAttribute("errorTitle", "System Error");
        model.addAttribute("errorMessage", "An unexpected error occurred. Please try again later.");
        return "error";
    }
}
