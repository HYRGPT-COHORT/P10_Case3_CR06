<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Booking Confirmed | FluxAir</title>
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
                    <a href="<c:url value='/' />">Book Another Flight</a>
                </div>
            </nav>

            <main class="main-container">
                <div class="glass-panel success-card">
                    <div class="success-icon">
                        <i class="ri-check-line"></i>
                    </div>

                    <h1 style="font-size:2.5rem; margin-bottom:0.1rem;">Booking Confirmed!</h1>
                    <p style="color:var(--text-secondary); margin-bottom: 1rem;">Your e-ticket has been sent to
                        <strong>${email}</strong>.</p>

                    <div class="ticket-details">
                        <div class="pnr">
                            <span>Booking Reference (PNR)</span>
                            <h3>${pnr}</h3>
                        </div>

                        <div class="ticket-group">
                            <span>Passenger Name</span>
                            <strong>${firstName} ${lastName}</strong>
                        </div>

                        <div class="ticket-group">
                            <span>Flight Number</span>
                            <strong>${flightNo}</strong>
                        </div>

                        <div class="ticket-group">
                            <span>Class</span>
                            <strong>Economy</strong>
                        </div>

                        <div class="ticket-group">
                            <span>Status</span>
                            <strong style="color:#10b981;">Confirmed</strong>
                        </div>
                    </div>

                    <div style="display:flex; gap:1rem; width:100%; margin-top:1rem;">
                        <button class="btn-outline"
                            style="flex:1; display:flex; align-items:center; justify-content:center; gap:0.5rem;"
                            onclick="window.print()">
                            <i class="ri-printer-line"></i> Print Ticket
                        </button>
                        <a href="<c:url value='/' />" class="btn-primary" style="flex:1;">
                            Close <i class="ri-home-4-line"></i>
                        </a>
                    </div>
                </div>
            </main>
        </body>

        </html>