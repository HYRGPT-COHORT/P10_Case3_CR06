<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Flights | FluxAir Admin</title>
    <link rel="stylesheet" href="<c:url value='/resources/css/style.css' />">
    <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
            background: var(--surface);
            border-radius: 12px;
            overflow: hidden;
        }

        th,
        td {
            padding: 1rem 1.2rem;
            text-align: left;
            border-bottom: 1px solid var(--border);
        }

        th {
            background: rgba(255, 255, 255, 0.05);
            color: var(--text-secondary);
            font-weight: 500;
        }

        tr:hover {
            background: rgba(255, 255, 255, 0.02);
        }

        .badge {
            padding: 0.3rem 0.6rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            background: rgba(16, 185, 129, 0.1);
            color: #10b981;
        }

        .journey-sections {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .journey-card {
            display: block;
            text-decoration: none;
            border: 1px solid var(--border);
            border-radius: 12px;
            padding: 1rem 1.2rem;
            background: var(--surface);
            color: inherit;
            transition: transform 0.2s ease, border-color 0.2s ease;
        }

        .journey-card:hover {
            transform: translateY(-2px);
            border-color: rgba(16, 185, 129, 0.45);
        }

        .journey-card.active {
            border-color: rgba(16, 185, 129, 0.65);
            box-shadow: 0 0 0 1px rgba(16, 185, 129, 0.35) inset;
        }
    </style>
</head>

<body>
<nav>
    <div class="logo">
        <a href="<c:url value='/admin/dashboard' />"
           style="text-decoration:none; color:inherit; display:flex; align-items:center; gap:0.5rem;">
            <i class="ri-plane-fill"></i> FluxAir
            <span style="font-size:0.9rem; color:var(--text-secondary); margin-left:0.5rem;">Admin</span>
        </a>
    </div>
    <div class="nav-links">
        <span style="display:flex; align-items:center; gap:0.5rem;"><i class="ri-user-settings-line"></i> ${name}</span>
        <a href="<c:url value='/admin/dashboard' />">Dashboard</a>
        <a href="<c:url value='/admin/flight/add' />">Add Flight</a>
        <a href="<c:url value='/logout' />" class="btn-outline" style="text-decoration:none;">Logout</a>
    </div>
</nav>

<main class="main-container" style="align-items: stretch; max-width: 1200px; margin: 0 auto; padding-top: 2rem;">
    <c:if test="${not empty param.created}">
        <div
            style="background: rgba(16, 185, 129, 0.1); border: 1px solid rgba(16, 185, 129, 0.3); color: #10b981; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
            <i class="ri-check-line"></i> Flight <strong>${param.created}</strong> was created successfully.
        </div>
    </c:if>

    <div class="glass-panel" style="padding:0; max-width:100%;">
        <div
            style="padding: 1.5rem; border-bottom: 1px solid var(--border); display:flex; justify-content:space-between; align-items:center; gap:1rem; flex-wrap:wrap;">
            <div>
                <h2 style="font-size: 1.4rem; margin-bottom:0.35rem;">Flight Management Panel</h2>
                <p style="color:var(--text-secondary);">View all existing flights and newly scheduled flights.</p>
            </div>
            <a href="<c:url value='/admin/flight/add' />" class="btn-primary" style="text-decoration:none;">
                <i class="ri-add-line"></i> Schedule New Flight
            </a>
        </div>

        <div style="padding: 1.25rem 1.5rem 0;">
            <h3 style="font-size:1.05rem; margin-bottom:0.75rem;">Journey Sections</h3>
            <div class="journey-sections">
                <a class="journey-card ${selectedFilter == 'UPCOMING' ? 'active' : ''}" href="<c:url value='/admin/flights/upcoming' />">
                    <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:0.45rem;">
                        <strong>Upcoming Journeys</strong>
                        <i class="ri-flight-takeoff-line"></i>
                    </div>
                    <div style="color:var(--text-secondary); font-size:0.9rem;">Time-based scheduled flights</div>
                    <div style="margin-top:0.5rem; font-size:1.15rem; font-weight:700;">${upcomingCount}</div>
                </a>

                <a class="journey-card ${selectedFilter == 'COMPLETED' ? 'active' : ''}" href="<c:url value='/admin/flights/completed' />">
                    <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:0.45rem;">
                        <strong>Completed Journeys</strong>
                        <i class="ri-check-double-line"></i>
                    </div>
                    <div style="color:var(--text-secondary); font-size:0.9rem;">Flights already completed by time</div>
                    <div style="margin-top:0.5rem; font-size:1.15rem; font-weight:700;">${completedCount}</div>
                </a>

                <a class="journey-card ${selectedFilter == 'ALL' ? 'active' : ''}" href="<c:url value='/admin/flights' />">
                    <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:0.45rem;">
                        <strong>All Flights</strong>
                        <i class="ri-list-check-3"></i>
                    </div>
                    <div style="color:var(--text-secondary); font-size:0.9rem;">Upcoming + completed journeys</div>
                    <div style="margin-top:0.5rem; font-size:1.15rem; font-weight:700;">${upcomingCount + completedCount}</div>
                </a>
            </div>
        </div>

        <div style="overflow-x:auto;">
            <table>
                <thead>
                <tr>
                    <th>Flight No.</th>
                    <th>Airline</th>
                    <th>Route</th>
                    <th>Departure Date</th>
                    <th>Departure</th>
                    <th>Arrival</th>
                    <th>Seats</th>
                    <th>Price</th>
                    <th>Status</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="flight" items="${flights}">
                    <tr>
                        <td><strong>${flight.flightNo}</strong></td>
                        <td>${flight.airline}</td>
                        <td>${flight.source} &rarr; ${flight.destination}</td>
                        <td>${flight.serviceDate}</td>
                        <td>${flight.departureTime}</td>
                        <td>${flight.arrivalTime}</td>
                        <td>${flight.seatCapacity}</td>
                        <td>₹<fmt:formatNumber value="${flight.price}" pattern="#,##0" /></td>
                        <td><span class="badge">${flight.status}</span></td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>

        <c:if test="${empty flights}">
            <div style="padding: 2rem; text-align:center; color:var(--text-secondary);">
                <i class="ri-flight-takeoff-line" style="font-size:2rem; display:block; margin-bottom:0.5rem;"></i>
                <c:choose>
                    <c:when test="${selectedFilter == 'UPCOMING'}">
                        No upcoming journeys found for the current time.
                    </c:when>
                    <c:when test="${selectedFilter == 'COMPLETED'}">
                        No completed journeys found for the current time.
                    </c:when>
                    <c:otherwise>
                        No flights available yet. Add your first flight from this panel.
                    </c:otherwise>
                </c:choose>
            </div>
        </c:if>
    </div>
</main>

</body>
</html>
