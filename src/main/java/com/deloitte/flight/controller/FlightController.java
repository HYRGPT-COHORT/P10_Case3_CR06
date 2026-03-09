package com.deloitte.flight.controller;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.SessionAttributes;
import org.springframework.web.bind.support.SessionStatus;

import com.deloitte.flight.exception.FlightNotFoundException;
import com.deloitte.flight.exception.SeatNotAvailableException;
import com.deloitte.flight.form.BookingForm;
import com.deloitte.flight.form.PassengerForm;
import com.deloitte.flight.model.Booking;
import com.deloitte.flight.model.Flight;
import com.deloitte.flight.model.Ticket;
import com.deloitte.flight.service.BookingService;
import com.deloitte.flight.service.FlightService;

@Controller
@SessionAttributes("bookingForm")
public class FlightController {

    @Autowired
    private FlightService flightService;

    @Autowired
    private BookingService bookingService;

    @GetMapping({ "/", "/home" })
    public String showHomePage(Model model, HttpSession session) {
        model.addAttribute("role", session.getAttribute("userRole"));
        model.addAttribute("name", session.getAttribute("userName"));
        return "index";
    }

    @PostMapping("/search")
    public String searchFlights(@RequestParam("fromCity") String fromCity,
                                @RequestParam("toCity") String toCity,
                                @RequestParam("date") String date,
                                Model model) {

        String normalizedFromCity = fromCity == null ? "" : fromCity.trim();
        String normalizedToCity = toCity == null ? "" : toCity.trim();

        model.addAttribute("fromCity", normalizedFromCity);
        model.addAttribute("toCity", normalizedToCity);
        model.addAttribute("date", date);

        List<Flight> flights = flightService.searchFlights(normalizedFromCity, normalizedToCity);
        model.addAttribute("flights", flights);

        return "flights";
    }

    @ModelAttribute("bookingForm")
    public BookingForm bookingForm() {
        return new BookingForm();
    }

    @GetMapping("/book")
    public String showBookingPage(@RequestParam("flightNo") String flightNo,
                                  @RequestParam(value = "journeyDate", required = false) String journeyDate,
                                  HttpSession session,
                                  Model model,
                                  @ModelAttribute("bookingForm") BookingForm bookingForm) {

        if (session.getAttribute("userEmail") == null) {
            return "redirect:/login";
        }

        bookingForm.setFlightNo(flightNo);

        Flight selectedFlight = flightService.getFlightByNo(flightNo);
        model.addAttribute("availableSeats", selectedFlight == null ? 0 : selectedFlight.getSeatCapacity());

        if (journeyDate != null && !journeyDate.isBlank()) {
            bookingForm.setJourneyDate(LocalDate.parse(journeyDate)); // expects yyyy-MM-dd
        }

        // used by your JSP header fallback
        model.addAttribute("flightNo", flightNo);

        return "book";
    }

    @PostMapping("/book/check")
    public String checkAvailability(@Valid @ModelAttribute("bookingForm") BookingForm bookingForm,
                                    BindingResult bindingResult,
                                    HttpSession session,
                                    Model model) {

        if (session.getAttribute("userEmail") == null) {
            return "redirect:/login";
        }

        if (bindingResult.hasErrors()) {
            model.addAttribute("flightNo", bookingForm.getFlightNo());
            Flight selectedFlight = flightService.getFlightByNo(bookingForm.getFlightNo());
            model.addAttribute("availableSeats", selectedFlight == null ? 0 : selectedFlight.getSeatCapacity());
            return "book";
        }

        Flight flight = flightService.getFlightByNo(bookingForm.getFlightNo());
        if (flight == null) {
            throw new FlightNotFoundException("Selected flight was not found.");
        }

        int requested = bookingForm.getPassengerCount();

        // NOTE: seatCapacity is typically TOTAL seats, not AVAILABLE seats.
        // If you have an "availableSeats" field, use that instead.
        int available = flight.getSeatCapacity();

        if (available < requested) {
            throw new SeatNotAvailableException(bookingForm.getFlightNo(), available);
        }

        // Pre-create N passenger forms so add-passenger.jsp can render indexed fields
        List<PassengerForm> passengers = new ArrayList<>();
        for (int i = 0; i < requested; i++) {
            passengers.add(new PassengerForm());
        }
        bookingForm.setPassengers(passengers);

        // IMPORTANT: this should match your JSP filename "add-passenger.jsp"
        return "add-passenger";
    }

    @PostMapping("/book/confirm")
    public String confirmBooking(@Valid @ModelAttribute("bookingForm") BookingForm bookingForm,
                                 BindingResult bindingResult,
                                 HttpSession session,
                                 Model model,
                                 SessionStatus sessionStatus) {

        if (session.getAttribute("userEmail") == null) {
            return "redirect:/login";
        }

        // Defensive check: if someone posts without going through /book/check
        if (bookingForm.getPassengers() == null || bookingForm.getPassengers().isEmpty()) {
            bindingResult.reject("passengers.missing", "Please enter passenger details.");
            return "add-passenger";
        }

        if (bindingResult.hasErrors()) {
            return "add-passenger";
        }

        // Re-check seats for safety
        Flight flight = flightService.getFlightByNo(bookingForm.getFlightNo());
        if (flight == null) {
            throw new FlightNotFoundException("Selected flight was not found.");
        }
        if (flight.getSeatCapacity() < bookingForm.getPassengerCount()) {
            throw new SeatNotAvailableException(bookingForm.getFlightNo(), flight.getSeatCapacity());
        }

        String userEmail = (String) session.getAttribute("userEmail");

        // Assumes BookingService has this method; if not, generate PNR here.
        String pnr = bookingService.generatePnr();

        Booking booking = new Booking();
        booking.setBookingDate(LocalDate.now());
        booking.setJourneyDate(bookingForm.getJourneyDate());
        booking.setSeats(bookingForm.getPassengerCount());
        booking.setStatus("CONFIRMED");
        booking.setFlightNo(bookingForm.getFlightNo());
        booking.setUserEmail(userEmail);
        booking.setPnr(pnr);
        booking.setTotalPrice(flight.getPrice() * bookingForm.getPassengerCount());

        List<Ticket> tickets = new ArrayList<>();
        for (PassengerForm pf : bookingForm.getPassengers()) {
            Ticket t = new Ticket();
            t.setPnrNo(pnr);
            t.setPassengerFirstName(pf.getFirstName());
            t.setPassengerLastName(pf.getLastName());
            t.setAge(pf.getAge());
            t.setGender(pf.getGender());
            t.setEmail(pf.getEmail());
            t.setPassport(pf.getPassport());
            t.setFlightNo(bookingForm.getFlightNo());
            t.setStatus("ACTIVE");
            tickets.add(t);
        }

        bookingService.confirmBooking(booking, tickets);

        model.addAttribute("pnr", pnr);
        model.addAttribute("flightNo", bookingForm.getFlightNo());
        model.addAttribute("journeyDate", bookingForm.getJourneyDate());
        model.addAttribute("tickets", tickets);

        sessionStatus.setComplete(); // clears @SessionAttributes("bookingForm")
        return "success";
    }
}
