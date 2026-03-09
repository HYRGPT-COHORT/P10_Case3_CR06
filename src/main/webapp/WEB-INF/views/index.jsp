<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Deloitte Flights | Elevate Your Journey</title>
            <link rel="stylesheet" href="<c:url value='/resources/css/style.css' />">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
        </head>

        <body>
            <nav>
                <div class="logo">
                    <i class="ri-plane-fill"></i> SKYFLUX
                </div>
                <div class="nav-links">
                    <a href="#">Explore</a>
                    <c:if test="${empty hideUserActions}">
                        <c:choose>
                            <c:when test="${not empty sessionScope.userRole}">
                                <c:if test="${sessionScope.userRole == 'ADMIN'}">
                                    <a href="<c:url value='/admin/dashboard' />">Admin Dashboard</a>
                                </c:if>
                                <c:if test="${sessionScope.userRole == 'USER'}">
                                    <a href="<c:url value='/user/dashboard' />">My Dashboard</a>
                                </c:if>
                                <a href="<c:url value='/logout' />" class="btn-outline"
                                    style="text-decoration:none;">Logout</a>
                            </c:when>
                            <c:otherwise>
                                <a href="<c:url value='/login' />" class="btn-outline" style="text-decoration:none;">Sign
                                    In</a>
                            </c:otherwise>
                        </c:choose>
                    </c:if>
                </div>
            </nav>

            <main class="main-container">
                <div class="hero">
                    <h1>Where will you go next?</h1>
                    <p>Experience premium travel with seamless bookings, curated destinations, and exceptional service.
                    </p>
                </div>

                <div class="glass-panel">
                    <form action="<c:url value='/search' />" method="POST" class="search-form">
                        <div class="input-group">
                            <label for="fromCity">From</label>
                            <div style="position:relative;">
                                <i class="ri-map-pin-line"
                                    style="position:absolute; left:1rem; top:50%; transform:translateY(-50%); color:var(--text-secondary);"></i>
                                <input type="text" id="fromCity" name="fromCity" placeholder="City or Airport" required
                                    style="padding-left: 2.5rem; width:100%;">
                            </div>
                        </div>

                        <div class="input-group">
                            <label for="toCity">To</label>
                            <div style="position:relative;">
                                <i class="ri-map-pin-range-line"
                                    style="position:absolute; left:1rem; top:50%; transform:translateY(-50%); color:var(--text-secondary);"></i>
                                <input type="text" id="toCity" name="toCity" placeholder="City or Airport" required
                                    style="padding-left: 2.5rem; width:100%;">
                            </div>
                        </div>

                        <div class="input-group">
                            <label for="date">Departure</label>
                            <input type="date" id="date" name="date" required>
                        </div>

                        <div class="input-group">
                            <label for="passengers">Passengers</label>
                            <select id="passengers" name="passengers">
                                <option value="1">1 Adult</option>
                                <option value="2">2 Adults</option>
                                <option value="3">3 Adults</option>
                                <option value="4">4 Adults</option>
                            </select>
                        </div>

                        <button type="submit" class="btn-primary">
                            Search Flights <i class="ri-arrow-right-line"></i>
                        </button>
                    </form>
                </div>
            </main>
        </body>

        </html>