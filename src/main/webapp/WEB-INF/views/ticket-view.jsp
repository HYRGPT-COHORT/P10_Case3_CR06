<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ticket Details | FluxAir</title>
    <link rel="stylesheet" href="<c:url value='/resources/css/style.css' />">
    <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
    <style>
        .ticket-card {
            background: var(--surface);
            border: 1px solid var(--border);
            padding: 1rem 1.2rem;
            border-radius: 12px;
            margin-bottom: 0.8rem;
        }
    </style>
</head>

<body>
<nav>
    <div class="logo">
        <a href="<c:url value='/' />"
           style="text-decoration:none; color:inherit; display:flex; align-items:center; gap:0.5rem;">
            <i class="ri-plane-fill"></i> FluxAir
        </a>
    </div>
    <div class="nav-links">
        <a href="<c:url value='/user/bookings' />">Back to My Bookings</a>
        <span style="display:flex; align-items:center; gap:0.5rem;"><i class="ri-user-line"></i> ${name}</span>
    </div>
</nav>

<main class="main-container" style="align-items: stretch; max-width: 950px; margin: 0 auto; padding-top: 2rem;">
    <div class="glass-panel" style="padding:2rem;">
        <h2 style="font-size:1.8rem; margin-bottom:0.3rem;">Ticket View</h2>
        <p style="color:var(--text-secondary); margin-bottom:1.2rem;">
            PNR <strong>${booking.pnr}</strong> • Flight <strong>${booking.flightNo}</strong> • Journey Date <strong>${booking.journeyDate}</strong>
        </p>
        <p style="color:var(--text-secondary); margin-bottom:1rem;">
            Booking Date <strong>${booking.bookingDate}</strong> • Current Status <strong>${booking.status}</strong>
        </p>

        <c:if test="${not empty flight}">
            <p style="color:var(--text-secondary); margin-bottom:1rem;">
                Route: <strong>${flight.source}</strong> to <strong>${flight.destination}</strong> • Departure: <strong>${flight.departureTime}</strong>
            </p>
        </c:if>

        <h3 style="font-size:1.1rem; margin-bottom:0.75rem;">Passengers (${booking.seats})</h3>

        <c:forEach var="ticket" items="${tickets}" varStatus="status">
            <div class="ticket-card">
                <p style="margin:0 0 0.25rem 0;"><strong>Passenger ${status.index + 1}:</strong> ${ticket.passengerFirstName} ${ticket.passengerLastName}</p>
                <p style="margin:0; color:var(--text-secondary); font-size:0.9rem;">
                    Age: <strong>${ticket.age}</strong> • Gender: <strong>${ticket.gender}</strong> • Email: <strong>${ticket.email}</strong>
                </p>
            </div>
        </c:forEach>

        <c:if test="${empty tickets}">
            <div style="padding:1rem 0; color:var(--text-secondary);">No ticket details found for this PNR.</div>
        </c:if>

        <div style="display:flex; gap:0.7rem; margin-top:1rem;">
            <button class="btn-outline" onclick="window.print()" style="display:flex; align-items:center; gap:0.4rem;">
                <i class="ri-printer-line"></i> Print
            </button>
            <a href="<c:url value='/user/bookings' />" class="btn-primary" style="text-decoration:none;">Done</a>
        </div>
    </div>
</main>
</body>
</html>
