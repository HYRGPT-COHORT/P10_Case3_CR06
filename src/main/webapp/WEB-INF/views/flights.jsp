<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Flight Results | FluxAir</title>
    <link rel="stylesheet" href="<c:url value='/resources/css/style.css' />">
    <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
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
        <a href="<c:url value='/' />">Modify Search</a>
    </div>
</nav>

<main class="main-container" style="padding-top:2rem;">
    <div style="width:100%; max-width:1000px; margin-bottom: 2rem;">
        <h2 style="font-size:2rem; margin-bottom:0.5rem;">Select your departure flight</h2>
        <p style="color:var(--text-secondary); display:flex; align-items:center; gap:0.5rem; font-size:1.1rem;">
            <strong>${fromCity}</strong> <i class="ri-arrow-right-line"></i> <strong>${toCity}</strong>
            <span style="margin: 0 1rem; color:var(--border);">|</span>
            <i class="ri-calendar-event-line"></i> ${date}
        </p>
    </div>

    <div class="flight-list" style="width:100%; max-width:1000px;">
        <c:forEach var="flight" items="${flights}">
            <div class="flight-card">
                <div class="airline-info">
                    <div style="width:40px; height:40px; border-radius:8px; background:rgba(255,255,255,0.05); display:flex; justify-content:center; align-items:center; border:1px solid var(--border);">
                        <i class="ri-flight-takeoff-line" style="font-size:1.5rem; color:var(--text-secondary);"></i>
                    </div>
                    <div>
                        <h3>${flight.airline}</h3>
                        <p>${flight.flightNo}</p>
                    </div>
                </div>

                <div class="flight-route">
                    <div class="time-box">
                        <h2>${flight.departureTime}</h2>
                        <p>${flight.source}</p>
                    </div>

                    <div class="flight-duration">
                        <span style="font-size:0.8rem; color:var(--text-secondary);">2h 30m</span>
                        <div class="line-wrapper">
                            <div class="dot"></div>
                            <div class="line"></div>
                            <i class="ri-plane-fill plane-icon"></i>
                            <div class="line"></div>
                            <div class="dot" style="border-color:var(--secondary);"></div>
                        </div>
                        <span style="font-size:0.8rem; color:var(--text-secondary);">Direct</span>
                    </div>

                    <div class="time-box">
                        <h2>${flight.arrivalTime}</h2>
                        <p>${flight.destination}</p>
                    </div>
                </div>

                <div class="flight-price">
                    <p style="font-size:0.9rem; color:var(--text-secondary);">Economy</p>
                    <p style="font-size:0.85rem; color:var(--text-secondary); margin-bottom:0.3rem;">Available Seats: <strong>${flight.seatCapacity}</strong></p>
                    <h2>₹${flight.price}</h2>

                    <%-- UPDATED: pass journeyDate along with flightNo --%>
                    <a href="<c:url value='/book'>
                               <c:param name='flightNo' value='${flight.flightNo}'/>
                               <c:param name='journeyDate' value='${date}'/>
                             </c:url>"
                       class="btn-primary" style="padding: 0.6rem 1.5rem; width:100%;">
                        Select <i class="ri-arrow-right-s-line"></i>
                    </a>
                </div>
            </div>
        </c:forEach>

        <c:if test="${empty flights}">
            <div class="glass-panel" style="text-align:center; padding: 4rem;">
                <i class="ri-flight-land-line" style="font-size:4rem; color:var(--border); margin-bottom:1rem; display:block;"></i>
                <h2>No flights found</h2>
                <p style="color:var(--text-secondary); margin-top:0.5rem;">Try modifying your search criteria.</p>
            </div>
        </c:if>
    </div>
</main>

</body>
</html>
