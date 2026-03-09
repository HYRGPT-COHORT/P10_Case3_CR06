<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>User Dashboard | FluxAir</title>
            <link rel="stylesheet" href="<c:url value='/resources/css/style.css' />">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
            <style>
                .dashboard-header {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-bottom: 2rem;
                }

                .quick-link-card {
                    background: var(--surface);
                    border: 1px solid var(--border);
                    padding: 1.8rem;
                    border-radius: 12px;
                    margin-bottom: 1.5rem;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                }

                .flight-info {
                    display: flex;
                    gap: 2rem;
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
                    <a href="<c:url value='/user/bookings' />">My Bookings</a>
                    <span style="display:flex; align-items:center; gap:0.5rem;"><i class="ri-user-line"></i>
                        ${name}</span>
                    <a href="<c:url value='/logout' />" class="btn-outline" style="text-decoration:none;">Logout</a>
                </div>
            </nav>

            <main class="main-container"
                style="align-items: stretch; max-width: 1000px; margin: 0 auto; padding-top: 2rem;">

                <c:if test="${not empty param.message}">
                    <div
                        style="background: rgba(16, 185, 129, 0.1); border: 1px solid rgba(16, 185, 129, 0.3); color: #10b981; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
                        <i class="ri-check-line"></i> ${param.message}
                    </div>
                </c:if>

                <div class="dashboard-header">
                    <div>
                        <h1 style="font-size: 2rem;">User Dashboard</h1>
                        <p style="color:var(--text-secondary);">Use quick links to manage bookings or search flights.</p>
                    </div>
                </div>

                <div class="glass-panel" style="padding: 2rem;">
                    <h3
                        style="font-size: 1.2rem; margin-bottom: 1.5rem; border-bottom: 1px solid var(--border); padding-bottom: 1rem;">
                        Quick Access</h3>

                    <div class="quick-link-card">
                        <div class="flight-info">
                            <div
                                style="width:50px; height:50px; background:rgba(255,255,255,0.05); border-radius:10px; display:flex; justify-content:center; align-items:center; border:1px solid var(--border);">
                                <i class="ri-ticket-2-line" style="color:var(--primary); font-size:1.5rem;"></i>
                            </div>
                            <div>
                                <h4 style="font-size:1.1rem; margin-bottom:0.2rem;">My Bookings</h4>
                                <p style="color:var(--text-secondary); font-size:0.9rem;">View all your bookings, open tickets, and cancel when needed.</p>
                            </div>
                        </div>
                        <a href="<c:url value='/user/bookings' />" class="btn-primary" style="text-decoration:none;">Open</a>
                    </div>

                    <div class="quick-link-card">
                        <div class="flight-info">
                            <div
                                style="width:50px; height:50px; background:rgba(255,255,255,0.05); border-radius:10px; display:flex; justify-content:center; align-items:center; border:1px solid var(--border);">
                                <i class="ri-search-line" style="color:var(--primary); font-size:1.5rem;"></i>
                            </div>
                            <div>
                                <h4 style="font-size:1.1rem; margin-bottom:0.2rem;">Search Flights</h4>
                                <p style="color:var(--text-secondary); font-size:0.9rem;">Go to the search page without login/signup/user action options.</p>
                            </div>
                        </div>
                        <a href="<c:url value='/user/search-flights' />" class="btn-primary" style="text-decoration:none;">Open</a>
                    </div>

                </div>
            </main>
        </body>

        </html>