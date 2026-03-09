package com.deloitte.flight.controller;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.stream.Collectors;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.deloitte.flight.model.Booking;
import com.deloitte.flight.model.Flight;
import com.deloitte.flight.service.BookingService;
import com.deloitte.flight.service.FlightService;
import com.deloitte.flight.service.UserService;

@Controller

@RequestMapping("/user")


public class UserController {
	private static final String SESSION_USER_ROLE = "userRole";
	private static final String SESSION_USER_EMAIL = "userEmail";
	private static final String SESSION_USER_NAME = "userName";
	private static final String USER_ROLE = "USER";
	private static final String REDIRECT_LOGIN = "redirect:/login";

	private final BookingService bookingService;
	private final FlightService flightService;
	private final UserService userService;

	@Autowired
	public UserController(BookingService bookingService, FlightService flightService, UserService userService) {
		this.bookingService = bookingService;
		this.flightService = flightService;
		this.userService = userService;
	}
	
	@GetMapping("/showIndex")
	public ModelAndView showIndex() {
		
		ModelAndView mv = new ModelAndView();
		mv.setViewName("index");
		
		return mv;
	}

	@GetMapping("/dashboard")

	public String showDashboard(HttpSession session, Model model) {

		if (session.getAttribute(SESSION_USER_ROLE) == null || !USER_ROLE.equals(session.getAttribute(SESSION_USER_ROLE))) {

			return REDIRECT_LOGIN;

		}

		model.addAttribute("name", session.getAttribute(SESSION_USER_NAME));
		userService.getUserByEmail((String) session.getAttribute(SESSION_USER_EMAIL));

		return "user-dashboard";

	}

	@GetMapping("/bookings")
	public String showMyBookings(HttpSession session, Model model) {
		if (session.getAttribute(SESSION_USER_ROLE) == null || !USER_ROLE.equals(session.getAttribute(SESSION_USER_ROLE))) {
			return REDIRECT_LOGIN;
		}

		String userEmail = (String) session.getAttribute(SESSION_USER_EMAIL);
		userService.getUserByEmail(userEmail);
		List<BookingSummaryView> bookingViews = bookingService.getUserBookings(userEmail).stream()
				.map(this::toBookingSummaryView)
				.collect(Collectors.toList());

		model.addAttribute("name", session.getAttribute(SESSION_USER_NAME));
		model.addAttribute("bookings", bookingViews);
		return "my-bookings";
	}

	@GetMapping("/bookings/ticket")
	public String viewTicket(@RequestParam("pnr") String pnr, HttpSession session, Model model) {
		if (session.getAttribute(SESSION_USER_ROLE) == null || !USER_ROLE.equals(session.getAttribute(SESSION_USER_ROLE))) {
			return REDIRECT_LOGIN;
		}

		Booking booking = bookingService.getBookingDetails(pnr);
		String userEmail = (String) session.getAttribute(SESSION_USER_EMAIL);

		if (booking == null || booking.getUserEmail() == null || !booking.getUserEmail().equalsIgnoreCase(userEmail)) {
			return "redirect:/user/bookings?error=Booking+not+found";
		}

		Flight flight = flightService.getFlightByNo(booking.getFlightNo());
		model.addAttribute("name", session.getAttribute(SESSION_USER_NAME));
		model.addAttribute("booking", booking);
		model.addAttribute("flight", flight);
		model.addAttribute("tickets", bookingService.getTicketsByPnr(pnr));
		return "ticket-view";
	}

	@GetMapping("/search-flights")
	public String userSearchFlights(HttpSession session, Model model) {
		if (session.getAttribute(SESSION_USER_ROLE) == null || !USER_ROLE.equals(session.getAttribute(SESSION_USER_ROLE))) {
			return REDIRECT_LOGIN;
		}

		model.addAttribute("hideUserActions", true);
		return "index";
	}

	@PostMapping("/booking/cancel")

	public String cancelBooking(@RequestParam("pnr") String pnr, HttpSession session, Model model) {

		if (session.getAttribute(SESSION_USER_ROLE) == null || !USER_ROLE.equals(session.getAttribute(SESSION_USER_ROLE))) {

			return REDIRECT_LOGIN;

		}

		Booking booking = bookingService.getBookingDetails(pnr);
		String userEmail = (String) session.getAttribute(SESSION_USER_EMAIL);

		if (booking == null || booking.getUserEmail() == null || !booking.getUserEmail().equalsIgnoreCase(userEmail)) {
			return "redirect:/user/bookings?error=Booking+not+found";
		}

		if (!"CONFIRMED".equalsIgnoreCase(booking.getStatus())) {
			return "redirect:/user/bookings?message=Booking+" + pnr + "+is+already+cancelled";
		}

		bookingService.cancelBooking(pnr);

		return "redirect:/user/bookings?message=Booking+" + pnr + "+has+been+successfully+cancelled";

	}

	private BookingSummaryView toBookingSummaryView(Booking booking) {
		Flight flight = flightService.getFlightByNo(booking.getFlightNo());

		BookingSummaryView view = new BookingSummaryView();
		view.setPnr(booking.getPnr());
		view.setFlightNo(booking.getFlightNo());
		view.setBookingDate(booking.getBookingDate());
		view.setJourneyDate(booking.getJourneyDate());
		view.setSeats(booking.getSeats());
		view.setRawStatus(booking.getStatus());

		if (flight != null) {
			view.setAirline(flight.getAirline());
			view.setSource(flight.getSource());
			view.setDestination(flight.getDestination());
			view.setDepartureTime(flight.getDepartureTime() == null ? "-" : flight.getDepartureTime().toString());
		} else {
			view.setAirline("-");
			view.setSource("-");
			view.setDestination("-");
			view.setDepartureTime("-");
		}

		view.setStatus(resolveUserBookingStatus(booking, flight));

		return view;
	}

	private String resolveUserBookingStatus(Booking booking, Flight flight) {
		if (booking.getStatus() != null && "CANCELLED".equalsIgnoreCase(booking.getStatus())) {
			return "CANCELLED";
		}

		LocalDate today = LocalDate.now();
		LocalDate journeyDate = booking.getJourneyDate();

		if (journeyDate == null) {
			return "SCHEDULED";
		}

		if (journeyDate.isBefore(today)) {
			return "ALREADY BOARDED";
		}

		if (journeyDate.isAfter(today)) {
			return "SCHEDULED";
		}

		if (flight == null || flight.getDepartureTime() == null) {
			return "SCHEDULED";
		}

		LocalTime now = LocalTime.now();
		LocalTime departure = flight.getDepartureTime();

		if (!departure.isAfter(now)) {
			return "ALREADY BOARDED";
		}

		if (!departure.isAfter(now.plusHours(2))) {
			return "ABOUT TO BOARD";
		}

		return "SCHEDULED";
	}

	public static class BookingSummaryView {
		private String pnr;
		private String flightNo;
		private String airline;
		private String source;
		private String destination;
		private String departureTime;
		private LocalDate bookingDate;
		private LocalDate journeyDate;
		private int seats;
		private String rawStatus;
		private String status;

		public String getPnr() {
			return pnr;
		}

		public void setPnr(String pnr) {
			this.pnr = pnr;
		}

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

		public String getDepartureTime() {
			return departureTime;
		}

		public void setDepartureTime(String departureTime) {
			this.departureTime = departureTime;
		}

		public LocalDate getJourneyDate() {
			return journeyDate;
		}

		public void setJourneyDate(LocalDate journeyDate) {
			this.journeyDate = journeyDate;
		}

		public LocalDate getBookingDate() {
			return bookingDate;
		}

		public void setBookingDate(LocalDate bookingDate) {
			this.bookingDate = bookingDate;
		}

		public int getSeats() {
			return seats;
		}

		public void setSeats(int seats) {
			this.seats = seats;
		}

		public String getStatus() {
			return status;
		}

		public void setStatus(String status) {
			this.status = status;
		}

		public String getRawStatus() {
			return rawStatus;
		}

		public void setRawStatus(String rawStatus) {
			this.rawStatus = rawStatus;
		}
	}

}