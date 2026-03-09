package com.deloitte.flight.controller;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.List;
import java.util.Locale;
import java.util.stream.Collectors;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping; // <-- adjust if your Flight package differs
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.flight.model.Flight;
import com.deloitte.flight.service.BookingService;
import com.deloitte.flight.service.FlightService;
import com.deloitte.flight.service.UserService;

@Controller
@RequestMapping("/admin")
public class AdminController {
    private static final String SESSION_USER_ROLE = "userRole";
    private static final String SESSION_USER_NAME = "userName";
    private static final String ADMIN_ROLE = "ADMIN";
    private static final String REDIRECT_LOGIN = "redirect:/login";
	
	private static final DateTimeFormatter TIME_FMT =
	        DateTimeFormatter.ofPattern("hh:mm a", Locale.ENGLISH);

    @Autowired
    private FlightService flightService;

    @Autowired
    private BookingService bookingService;

    @Autowired
    private UserService userService;

    @GetMapping("/dashboard")
    public String showDashboard(HttpSession session, Model model) {

        // Secure Route
        if (session.getAttribute(SESSION_USER_ROLE) == null || !ADMIN_ROLE.equals(session.getAttribute(SESSION_USER_ROLE))) {
            return REDIRECT_LOGIN;
        }

        model.addAttribute("name", session.getAttribute(SESSION_USER_NAME));
        List<Flight> flights = flightService.getAllFlights();
        List<AdminFlightView> flightViews = flights.stream().map(this::toAdminFlightView).collect(Collectors.toList());
        model.addAttribute("flights", flightViews);
        model.addAttribute("flightCount", flights.size());
        model.addAttribute("activeBookingCount", bookingService.getActiveBookingCount(LocalDate.now()));
        model.addAttribute("totalBookingCount", bookingService.getTotalBookingCount());
        model.addAttribute("registeredUserCount", userService.getRegisteredUserCount());

        return "admin-dashboard";
    }

    @GetMapping("/flights")
    public String showFlights(HttpSession session, Model model) {
        return showFlightsByFilter(session, model, "ALL");
    }

    @GetMapping("/flights/upcoming")
    public String showUpcomingFlights(HttpSession session, Model model) {
        return showFlightsByFilter(session, model, "UPCOMING");
    }

    @GetMapping("/flights/completed")
    public String showCompletedFlights(HttpSession session, Model model) {
        return showFlightsByFilter(session, model, "COMPLETED");
    }

    @GetMapping("/flight/add")
    public String showAddFlight(HttpSession session) {
        if (session.getAttribute(SESSION_USER_ROLE) == null || !ADMIN_ROLE.equals(session.getAttribute(SESSION_USER_ROLE))) {
            return REDIRECT_LOGIN;
        }
        return "add-flight";
    }

    @PostMapping("/flight/add")
    public String processAddFlight(@RequestParam("flightNo") String flightNo,
                                   @RequestParam("airline") String airline,
                                   @RequestParam("source") String source,
                                   @RequestParam("destination") String destination,
                                   @RequestParam("departureDate") String departureDate,
                                   @RequestParam("departureTime") String departureTime,
                                   @RequestParam("arrivalTime") String arrivalTime,
                                   @RequestParam("price") double price,
                                   HttpSession session) {

        if (session.getAttribute(SESSION_USER_ROLE) == null || !ADMIN_ROLE.equals(session.getAttribute(SESSION_USER_ROLE))) {
            return REDIRECT_LOGIN;
        }

        try {
            Flight flight = new Flight();
            flight.setFlightNo(flightNo == null ? "" : flightNo.trim().toUpperCase(Locale.ENGLISH));
            flight.setAirline(airline == null ? "" : airline.trim());
            flight.setSource(source == null ? "" : source.trim().toUpperCase(Locale.ENGLISH));
            flight.setDestination(destination == null ? "" : destination.trim().toUpperCase(Locale.ENGLISH));
            flight.setDepartureDate(parseDate(departureDate));
            flight.setDepartureTime(parseTime(departureTime));
            flight.setArrivalTime(parseTime(arrivalTime));
            flight.setPrice(price);

            // seatCapacity defaults to 100 in Flight model constructor.
            flightService.addFlight(flight);
            return "redirect:/admin/flights?created=" + flight.getFlightNo();
        } catch (Exception ex) {
            return "redirect:/admin/flight/add?error=Unable+to+add+flight";
        }
    }

    private AdminFlightView toAdminFlightView(Flight flight) {
        AdminFlightView view = new AdminFlightView();
        view.setFlightNo(flight.getFlightNo());
        view.setAirline(flight.getAirline());
        view.setSource(flight.getSource());
        view.setDestination(flight.getDestination());
        view.setDepartureTime(flight.getDepartureTime());
        view.setArrivalTime(flight.getArrivalTime());
        view.setSeatCapacity(flight.getSeatCapacity());
        view.setPrice(flight.getPrice());
        view.setServiceDate(flight.getDepartureDate());
        view.setStatus(resolveFlightStatus(flight));
        return view;
    }

    private String showFlightsByFilter(HttpSession session, Model model, String filter) {
        if (session.getAttribute(SESSION_USER_ROLE) == null || !ADMIN_ROLE.equals(session.getAttribute(SESSION_USER_ROLE))) {
            return REDIRECT_LOGIN;
        }

        model.addAttribute("name", session.getAttribute(SESSION_USER_NAME));
        List<AdminFlightView> allFlightViews = flightService.getAllFlights().stream().map(this::toAdminFlightView)
                .collect(Collectors.toList());

        List<AdminFlightView> filteredFlights = allFlightViews;
        if ("UPCOMING".equalsIgnoreCase(filter)) {
            filteredFlights = allFlightViews.stream().filter(this::isUpcomingFlight).collect(Collectors.toList());
        } else if ("COMPLETED".equalsIgnoreCase(filter)) {
            filteredFlights = allFlightViews.stream().filter(this::isCompletedFlight).collect(Collectors.toList());
        }

        long upcomingCount = allFlightViews.stream().filter(this::isUpcomingFlight).count();
        long completedCount = allFlightViews.stream().filter(this::isCompletedFlight).count();

        model.addAttribute("flights", filteredFlights);
        model.addAttribute("selectedFilter", filter.toUpperCase(Locale.ENGLISH));
        model.addAttribute("upcomingCount", upcomingCount);
        model.addAttribute("completedCount", completedCount);
        return "admin-flights";
    }

    private boolean isUpcomingFlight(AdminFlightView flight) {
        return "SCHEDULED".equalsIgnoreCase(flight.getStatus());
    }

    private boolean isCompletedFlight(AdminFlightView flight) {
        return "COMPLETED".equalsIgnoreCase(flight.getStatus());
    }

    private String resolveFlightStatus(Flight flight) {
        LocalDate today = LocalDate.now();
        if (flight.getDepartureDate() != null) {
            if (flight.getDepartureDate().isAfter(today)) {
                return "SCHEDULED";
            }
            if (flight.getDepartureDate().isBefore(today)) {
                return "COMPLETED";
            }
        }

        LocalTime now = LocalTime.now();
        if (flight.getArrivalTime() != null && !flight.getArrivalTime().isAfter(now)) {
            return "COMPLETED";
        }
        return "SCHEDULED";
    }

    private LocalDate parseDate(String input) {
        if (input == null || input.trim().isEmpty()) {
            throw new IllegalArgumentException("Departure date cannot be empty");
        }
        return LocalDate.parse(input.trim());
    }

    private LocalTime parseTime(String input) {
        if (input == null) {
            throw new IllegalArgumentException("Time cannot be null");
        }

        String trimmed = input.trim();

        // Supports HTML5 time input (HH:mm) and legacy values (hh:mm a).
        try {
            return LocalTime.parse(trimmed);
        } catch (DateTimeParseException ex) {
            return LocalTime.parse(trimmed, TIME_FMT);
        }
    }

    public static class AdminFlightView {
        private String flightNo;
        private String airline;
        private String source;
        private String destination;
        private LocalTime departureTime;
        private LocalTime arrivalTime;
        private int seatCapacity;
        private double price;
        private LocalDate serviceDate;
        private String status;

        public String getFlightNo() {
            return flightNo;
        }

        public void setFlightNo(String flightNo) {
            this.flightNo = flightNo;
        }

        public String getAirline() {
            return airline;
        }

        public void setAirline(String airline) {
            this.airline = airline;
        }

        public String getSource() {
            return source;
        }

        public void setSource(String source) {
            this.source = source;
        }

        public String getDestination() {
            return destination;
        }

        public void setDestination(String destination) {
            this.destination = destination;
        }

        public LocalTime getDepartureTime() {
            return departureTime;
        }

        public void setDepartureTime(LocalTime departureTime) {
            this.departureTime = departureTime;
        }

        public LocalTime getArrivalTime() {
            return arrivalTime;
        }

        public void setArrivalTime(LocalTime arrivalTime) {
            this.arrivalTime = arrivalTime;
        }

        public int getSeatCapacity() {
            return seatCapacity;
        }

        public void setSeatCapacity(int seatCapacity) {
            this.seatCapacity = seatCapacity;
        }

        public double getPrice() {
            return price;
        }

        public void setPrice(double price) {
            this.price = price;
        }

        public LocalDate getServiceDate() {
            return serviceDate;
        }

        public void setServiceDate(LocalDate serviceDate) {
            this.serviceDate = serviceDate;
        }

        public String getStatus() {
            return status;
        }

        public void setStatus(String status) {
            this.status = status;
        }
    }
}