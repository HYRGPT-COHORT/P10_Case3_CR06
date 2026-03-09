<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Sign Up | FluxAir</title>
            <link rel="stylesheet" href="<c:url value='/resources/css/style.css' />">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
        </head>

        <body style="display:flex; justify-content:center; align-items:center; min-height:100vh; padding: 2rem 0;">

            <div class="glass-panel" style="max-width: 500px; padding: 3rem;">
                <div style="text-align:center; margin-bottom: 2rem;">
                    <div class="logo" style="justify-content:center; font-size: 2rem; margin-bottom: 1rem;">
                        <i class="ri-plane-fill"></i> FluxAir
                    </div>
                    <h2 style="font-size: 1.8rem; margin-bottom:0.5rem;">Create Account</h2>
                    <p style="color:var(--text-secondary);">Join us to unlock exclusive travel deals.</p>
                </div>

                <c:if test="${not empty error}">
                    <div
                        style="background: rgba(239, 68, 68, 0.1); border: 1px solid rgba(239, 68, 68, 0.3); color: #ef4444; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem; text-align:center; font-size: 0.9rem;">
                        <i class="ri-error-warning-line"></i> ${error}
                    </div>
                </c:if>

                <c:if test="${not empty success}">
                    <div
                        style="background: rgba(16, 185, 129, 0.1); border: 1px solid rgba(16, 185, 129, 0.3); color: #10b981; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem; text-align:center; font-size: 0.9rem;">
                        <i class="ri-check-line"></i> ${success} <a href="<c:url value='/login' />"
                            style="color:white; text-decoration:underline;">Login here</a>.
                    </div>
                </c:if>

                <form action="<c:url value='/signupProc' />" method="POST">
                    <div class="input-group" style="margin-bottom: 1.5rem;">
                        <label for="name">Full Name</label>
                        <div style="position:relative;">
                            <i class="ri-user-line"
                                style="position:absolute; left:1rem; top:50%; transform:translateY(-50%); color:var(--text-secondary);"></i>
                            <input type="text" id="name" name="name" placeholder="John Doe" required
                                style="padding-left: 2.5rem; width:100%;">
                        </div>
                    </div>

                    <div class="input-group" style="margin-bottom: 1.5rem;">
                        <label for="email">Email Address</label>
                        <div style="position:relative;">
                            <i class="ri-mail-line"
                                style="position:absolute; left:1rem; top:50%; transform:translateY(-50%); color:var(--text-secondary);"></i>
                            <input type="email" id="email" name="email" placeholder="name@example.com" required
                                style="padding-left: 2.5rem; width:100%;">
                        </div>
                    </div>

                    <div class="input-group" style="margin-bottom: 1.5rem;">
                        <label for="password">Password</label>
                        <div style="position:relative;">
                            <i class="ri-lock-line"
                                style="position:absolute; left:1rem; top:50%; transform:translateY(-50%); color:var(--text-secondary);"></i>
                            <input type="password" id="password" name="password" placeholder="Min 8 characters" required
                                style="padding-left: 2.5rem; width:100%;">
                        </div>
                    </div>

                    <div class="input-group" style="margin-bottom: 2rem;">
                        <label for="phone">Phone Number</label>
                        <div style="position:relative;">
                            <i class="ri-phone-line"
                                style="position:absolute; left:1rem; top:50%; transform:translateY(-50%); color:var(--text-secondary);"></i>
                            <input type="text" id="phone" name="phone" placeholder="+91 9876543210" required
                                style="padding-left: 2.5rem; width:100%;">
                        </div>
                    </div>

                    <button type="submit" class="btn-primary"
                        style="width:100%; padding: 1rem; font-size:1.1rem; margin-bottom: 1.5rem;">
                        Create Account <i class="ri-user-add-line"></i>
                    </button>

                    <div style="text-align:center; color:var(--text-secondary); font-size: 0.9rem;">
                        Already have an account? <a href="<c:url value='/login' />"
                            style="color:var(--primary); text-decoration:none; font-weight:600;">Sign in</a>
                    </div>
                </form>
            </div>

        </body>

        </html>