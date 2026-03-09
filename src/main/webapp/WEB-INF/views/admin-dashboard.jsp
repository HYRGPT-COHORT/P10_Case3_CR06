<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Admin Dashboard | FluxAir</title>
                <link rel="stylesheet" href="<c:url value='/resources/css/style.css' />">
                <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
                <style>
                    .dashboard-header {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        margin-bottom: 2rem;
                    }

                    .stats-grid {
                        display: grid;
                        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                        gap: 1.5rem;
                        margin-bottom: 2rem;
                    }

                    .stat-card {
                        background: var(--surface);
                        border: 1px solid var(--border);
                        padding: 1.5rem;
                        border-radius: 12px;
                        display: flex;
                        align-items: center;
                        gap: 1rem;
                    }

                    .stat-icon {
                        width: 50px;
                        height: 50px;
                        border-radius: 10px;
                        background: rgba(99, 102, 241, 0.1);
                        color: var(--primary);
                        display: flex;
                        justify-content: center;
                        align-items: center;
                        font-size: 1.5rem;
                    }

                    table {
                        width: 100%;
                        border-collapse: collapse;
                        background: var(--surface);
                        border-radius: 12px;
                        overflow: hidden;
                    }

                    th,
                    td {
                        padding: 1rem 1.5rem;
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
                    }

                    .badge-active {
                        background: rgba(16, 185, 129, 0.1);
                        color: #10b981;
                    }
                </style>
            </head>

            <body>
                <nav>
                    <div class="logo">
                        <a href="<c:url value='/' />"
                            style="text-decoration:none; color:inherit; display:flex; align-items:center; gap:0.5rem;">
                            <i class="ri-plane-fill"></i> FluxAir <span
                                style="font-size:0.9rem; color:var(--text-secondary); margin-left:0.5rem;">Admin</span>
                        </a>
                    </div>
                    <div class="nav-links">
                        <span style="display:flex; align-items:center; gap:0.5rem;"><i
                                class="ri-user-settings-line"></i> ${name}</span>
                        <a href="<c:url value='/logout' />" class="btn-outline" style="text-decoration:none;">Logout</a>
                    </div>
                </nav>

                <main class="main-container"
                    style="align-items: stretch; max-width: 1200px; margin: 0 auto; padding-top: 2rem;">

                    <c:if test="${not empty param.success}">
                        <div
                            style="background: rgba(16, 185, 129, 0.1); border: 1px solid rgba(16, 185, 129, 0.3); color: #10b981; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
                            <i class="ri-check-line"></i> ${param.success}
                        </div>
                    </c:if>

                    <div class="dashboard-header">
                        <div>
                            <h1 style="font-size: 2rem;">Dashboard Overview</h1>
                            <p style="color:var(--text-secondary);">Manage flights, bookings, and system settings.</p>
                        </div>
                        <div style="display:flex; gap:0.75rem; flex-wrap:wrap;">
                            <a href="<c:url value='/admin/flights' />" class="btn-outline" style="text-decoration:none;">
                                <i class="ri-list-check-3"></i> View All Flights
                            </a>
                            <a href="<c:url value='/admin/flight/add' />" class="btn-primary" style="text-decoration:none;">
                                <i class="ri-add-line"></i> Schedule New Flight
                            </a>
                        </div>
                    </div>

                    <div class="stats-grid">
                        <div class="stat-card">
                            <div class="stat-icon"><i class="ri-flight-takeoff-line"></i></div>
                            <div>
                                <h3 style="font-size: 1.5rem; margin-bottom:0.2rem;">${activeBookingCount}</h3>
                                <p style="color:var(--text-secondary); font-size:0.9rem;">Active Bookings</p>
                            </div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-icon" style="background: rgba(16, 185, 129, 0.1); color: #10b981;"><i
                                    class="ri-ticket-2-line"></i></div>
                            <div>
                                <h3 style="font-size: 1.5rem; margin-bottom:0.2rem;">${totalBookingCount}</h3>
                                <p style="color:var(--text-secondary); font-size:0.9rem;">Total Bookings</p>
                            </div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-icon"
                                style="background: rgba(236, 72, 153, 0.1); color: var(--secondary);"><i
                                    class="ri-group-line"></i></div>
                            <div>
                                <h3 style="font-size: 1.5rem; margin-bottom:0.2rem;">${registeredUserCount}</h3>
                                <p style="color:var(--text-secondary); font-size:0.9rem;">Registered Users</p>
                            </div>
                        </div>
                    </div>

                    <div class="glass-panel" style="padding:0; max-width:100%;">
                        <div
                            style="padding: 1.5rem; border-bottom: 1px solid var(--border); display:flex; justify-content:space-between; align-items:center;">
                            <h3 style="font-size: 1.2rem;">Scheduled Flights</h3>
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
                                        <th>Capacity</th>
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
                                            <td>${flight.seatCapacity}
                                            </td>
                                            <td>₹
                                                <fmt:formatNumber value="${flight.price}" pattern="#,##0" />
                                            </td>
                                            <td><span class="badge badge-active">${flight.status}</span></td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </main>
            </body>

            </html>