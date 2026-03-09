<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Schedule Flight | FluxAir Admin</title>
            <link rel="stylesheet" href="<c:url value='/resources/css/style.css' />">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
        </head>

        <body>
            <nav>
                <div class="logo">
                    <a href="<c:url value='/admin/dashboard' />"
                        style="text-decoration:none; color:inherit; display:flex; align-items:center; gap:0.5rem;">
                        <i class="ri-plane-fill"></i> FluxAir <span
                            style="font-size:0.9rem; color:var(--text-secondary); margin-left:0.5rem;">Admin</span>
                    </a>
                </div>
                <div class="nav-links">
                    <a href="<c:url value='/admin/dashboard' />"><i class="ri-arrow-left-line"></i> Back to
                        Dashboard</a>
                    <a href="<c:url value='/admin/flights' />"><i class="ri-list-check-3"></i> View Flights</a>
                </div>
            </nav>

            <main class="main-container">
                <div class="glass-panel" style="max-width:800px; padding: 3rem;">
                    <c:if test="${not empty param.error}">
                        <div
                            style="background: rgba(239, 68, 68, 0.12); border: 1px solid rgba(239, 68, 68, 0.35); color: #ef4444; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
                            <i class="ri-error-warning-line"></i> ${param.error}
                        </div>
                    </c:if>

                    <div style="text-align:center; margin-bottom: 2.5rem;">
                        <div
                            style="width:60px; height:60px; background:rgba(99, 102, 241, 0.1); color:var(--primary); border-radius:50%; display:flex; justify-content:center; align-items:center; font-size:1.8rem; margin:0 auto 1rem;">
                            <i class="ri-flight-takeoff-line"></i>
                        </div>
                        <h2 style="font-size: 2.2rem; margin-bottom:0.5rem;">Schedule New Flight</h2>
                        <p style="color:var(--text-secondary);">Enter the flight details below. All new flights default
                            to 100 pax capacity per business rules.</p>
                    </div>

                    <form action="<c:url value='/admin/flight/add' />" method="POST">

                        <div style="display:grid; grid-template-columns: 1fr 1fr; gap:1.5rem; margin-bottom: 1.5rem;">
                            <div class="input-group">
                                <label for="flightNo">Flight Number</label>
                                <input type="text" id="flightNo" name="flightNo" placeholder="e.g. AI-202"
                                    style="text-transform:uppercase;" required>
                            </div>

                            <div class="input-group">
                                <label for="airline">Airline Carrier</label>
                                <input type="text" id="airline" name="airline" placeholder="e.g. Air India" required>
                            </div>
                        </div>

                        <div style="display:grid; grid-template-columns: 1fr 1fr; gap:1.5rem; margin-bottom: 1.5rem;">
                            <div class="input-group">
                                <label for="source">Source Airport</label>
                                <div style="position:relative;">
                                    <i class="ri-flight-takeoff-fill"
                                        style="position:absolute; left:1rem; top:50%; transform:translateY(-50%); color:var(--text-secondary);"></i>
                                    <input type="text" id="source" name="source" placeholder="City or Code" required
                                        style="padding-left: 2.5rem; width:100%;">
                                </div>
                            </div>

                            <div class="input-group">
                                <label for="destination">Destination Airport</label>
                                <div style="position:relative;">
                                    <i class="ri-flight-land-fill"
                                        style="position:absolute; left:1rem; top:50%; transform:translateY(-50%); color:var(--text-secondary);"></i>
                                    <input type="text" id="destination" name="destination" placeholder="City or Code"
                                        required style="padding-left: 2.5rem; width:100%;">
                                </div>
                            </div>
                        </div>

                        <div
                            style="display:grid; grid-template-columns: 1fr 1fr; gap:1.5rem; margin-bottom: 1.5rem;">
                            <div class="input-group">
                                <label for="departureDate">Departure Date</label>
                                <input type="date" id="departureDate" name="departureDate" required>
                            </div>
                        </div>

                        <div
                            style="display:grid; grid-template-columns: 1fr 1fr 1fr; gap:1.5rem; margin-bottom: 2.5rem;">
                            <div class="input-group">
                                <label for="departureTime">Departure Time</label>
                                <input type="time" id="departureTime" name="departureTime" required>
                            </div>

                            <div class="input-group">
                                <label for="arrivalTime">Arrival Time</label>
                                <input type="time" id="arrivalTime" name="arrivalTime" required>
                            </div>

                            <div class="input-group">
                                <label for="price">Base Price (INR)</label>
                                <input type="number" id="price" name="price" placeholder="4500" min="0" required>
                            </div>
                        </div>

                        <button type="submit" class="btn-primary"
                            style="width:100%; padding: 1.2rem; font-size:1.1rem;">
                            Publish Flight Schedule <i class="ri-send-plane-fill"></i>
                        </button>
                    </form>
                </div>
            </main>
        </body>

        </html>