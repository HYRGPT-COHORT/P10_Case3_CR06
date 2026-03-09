<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Bookings | FluxAir</title>
    <link rel="stylesheet" href="<c:url value='/resources/css/style.css' />">
    <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
    <style>
        .booking-card {
            background: var(--surface);
            border: 1px solid var(--border);
            padding: 1.25rem;
            border-radius: 12px;
            margin-bottom: 1rem;
            display: grid;
            grid-template-columns: 1.7fr 1fr auto;
            gap: 1rem;
            align-items: center;
        }

        .badge {
            padding: 0.3rem 0.6rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }

        .badge-active {
            background: rgba(16, 185, 129, 0.1);
            color: #10b981;
        }

        .badge-cancelled {
            background: rgba(239, 68, 68, 0.1);
            color: #ef4444;
        }

        .disabled-btn {
            opacity: 0.5;
            cursor: not-allowed;
            pointer-events: none;
        }

        @media (max-width: 900px) {
            .booking-card {
                grid-template-columns: 1fr;
            }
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
        <a href="<c:url value='/user/dashboard' />">Dashboard</a>
        <span style="display:flex; align-items:center; gap:0.5rem;"><i class="ri-user-line"></i> ${name}</span>
        <a href="<c:url value='/logout' />" class="btn-outline" style="text-decoration:none;">Logout</a>
    </div>
</nav>

<main class="main-container" style="align-items: stretch; max-width: 1100px; margin: 0 auto; padding-top: 2rem;">
    <c:if test="${not empty param.message}">
        <div style="background: rgba(16, 185, 129, 0.1); border: 1px solid rgba(16, 185, 129, 0.3); color: #10b981; padding: 1rem; border-radius: 8px; margin-bottom: 1rem;">
            <i class="ri-check-line"></i> ${param.message}
        </div>
    </c:if>

    <c:if test="${not empty param.error}">
        <div style="background: rgba(239, 68, 68, 0.1); border: 1px solid rgba(239, 68, 68, 0.3); color: #ef4444; padding: 1rem; border-radius: 8px; margin-bottom: 1rem;">
            <i class="ri-error-warning-line"></i> ${param.error}
        </div>
    </c:if>

    <div class="glass-panel" style="padding: 2rem;">
        <h2 style="font-size:1.8rem; margin-bottom:0.2rem;">My Bookings</h2>
        <p style="color:var(--text-secondary); margin-bottom:1.5rem;">Bookings linked to your account only.</p>

        <c:forEach var="booking" items="${bookings}">
            <div class="booking-card">
                <div>
                    <h4 style="font-size:1.05rem; margin-bottom:0.25rem;">${booking.source} to ${booking.destination}</h4>
                    <p style="color:var(--text-secondary); font-size:0.9rem; margin-bottom:0.2rem;">
                        Flight <strong>${booking.flightNo}</strong> • Date <strong>${booking.journeyDate}</strong> • Departure <strong>${booking.departureTime}</strong>
                    </p>
                    <p style="color:var(--text-secondary); font-size:0.85rem;">PNR: <strong>${booking.pnr}</strong> • Seats: <strong>${booking.seats}</strong> • Booked On: <strong>${booking.bookingDate}</strong></p>
                </div>

                <div>
                    <c:choose>
                        <c:when test="${booking.status == 'CANCELLED'}">
                            <span class="badge badge-cancelled">Cancelled</span>
                        </c:when>
                        <c:when test="${booking.status == 'ALREADY BOARDED'}">
                            <span class="badge badge-cancelled">Already Boarded</span>
                        </c:when>
                        <c:when test="${booking.status == 'ABOUT TO BOARD'}">
                            <span class="badge badge-active">About to Board</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge badge-active">${booking.status}</span>
                        </c:otherwise>
                    </c:choose>
                </div>

                <div style="display:flex; flex-direction:column; gap:0.5rem; min-width:180px;">
                    <a href="<c:url value='/user/bookings/ticket'><c:param name='pnr' value='${booking.pnr}'/></c:url>"
                       class="btn-outline" style="text-decoration:none; text-align:center;">
                        View Ticket
                    </a>

                    <c:choose>
                        <c:when test="${booking.rawStatus == 'CONFIRMED'}">
                            <form action="<c:url value='/user/booking/cancel' />" method="POST"
                                  onsubmit="return confirm('Are you sure you want to cancel this booking? Seats will be released.');"
                                  style="margin:0;">
                                <input type="hidden" name="pnr" value="${booking.pnr}">
                                <button type="submit" class="btn-outline"
                                        style="width:100%; color:#ef4444; border-color:rgba(239,68,68,0.3); background:rgba(239,68,68,0.05);">
                                    Cancel Ticket
                                </button>
                            </form>
                        </c:when>
                        <c:otherwise>
                            <button class="btn-outline disabled-btn"
                                    style="width:100%; color:#ef4444; border-color:rgba(239,68,68,0.3); background:rgba(239,68,68,0.05);"
                                    disabled>
                                Cancellation Disabled
                            </button>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </c:forEach>

        <c:if test="${empty bookings}">
            <div style="padding:1rem 0; color:var(--text-secondary); text-align:center;">No bookings found for your account.</div>
        </c:if>
    </div>
</main>
</body>
</html>
