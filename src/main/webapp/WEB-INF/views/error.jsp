<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Error | FluxAir</title>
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
                    <a href="<c:url value='/' />">Back to Home</a>
                </div>
            </nav>

            <main class="main-container">
                <div class="glass-panel success-card" style="border-color: rgba(239, 68, 68, 0.3);">
                    <div class="success-icon"
                        style="background: rgba(239, 68, 68, 0.1); color: #ef4444; box-shadow: 0 0 30px rgba(239, 68, 68, 0.2);">
                        <i class="ri-error-warning-line"></i>
                    </div>

                    <h1 style="font-size:2.5rem; margin-bottom:0.1rem;">${not empty errorTitle ? errorTitle : 'Oops!'}
                    </h1>
                    <p style="color:var(--text-secondary); margin-bottom: 2rem;">
                        ${not empty errorMessage ? errorMessage : 'Something went wrong while processing your request.'}
                    </p>

                    <a href="<c:url value='/' />" class="btn-primary">
                        Return to Homepage <i class="ri-home-4-line"></i>
                    </a>
                </div>
            </main>
        </body>

        </html>