<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Login | FluxAir</title>
            <link rel="stylesheet" href="<c:url value='/resources/css/style.css' />">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
        </head>

        <body style="display:flex; justify-content:center; align-items:center; min-height:100vh;">

            <div class="glass-panel" style="max-width: 450px; padding: 3rem;">
                <div style="text-align:center; margin-bottom: 2rem;">
                    <div class="logo" style="justify-content:center; font-size: 2rem; margin-bottom: 1rem;">
                        <i class="ri-plane-fill"></i> FluxAir
                    </div>
                    <h2 style="font-size: 1.8rem; margin-bottom:0.5rem;">Welcome back</h2>
                    <p style="color:var(--text-secondary);">Enter your credentials to access your account.</p>
                </div>

                <c:if test="${not empty error}">
                    <div
                        style="background: rgba(239, 68, 68, 0.1); border: 1px solid rgba(239, 68, 68, 0.3); color: #ef4444; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem; text-align:center; font-size: 0.9rem;">
                        <i class="ri-error-warning-line"></i> ${error}
                    </div>
                </c:if>

                <form action="<c:url value='/loginProc' />" method="POST">
                    <div class="input-group" style="margin-bottom: 1.5rem;">
                        <label for="username">Email Address</label>
                        <div style="position:relative;">
                            <i class="ri-mail-line"
                                style="position:absolute; left:1rem; top:50%; transform:translateY(-50%); color:var(--text-secondary);"></i>
                            <input type="email" id="username" name="username" placeholder="name@example.com" required value="${enteredUsername}"
                                style="padding-left: 2.5rem; width:100%;">
                        </div>
                    </div>

                    <div class="input-group" style="margin-bottom: 2rem;">
                        <label for="password">Password</label>
                        <div style="position:relative;">
                            <i class="ri-lock-line"
                                style="position:absolute; left:1rem; top:50%; transform:translateY(-50%); color:var(--text-secondary);"></i>
                            <input type="password" id="password" name="password" placeholder="••••••••" required
                                style="padding-left: 2.5rem; width:100%;">
                        </div>
                    </div>

                    <button type="submit" class="btn-primary"
                        style="width:100%; padding: 1rem; font-size:1.1rem; margin-bottom: 1.5rem;">
                        Sign In <i class="ri-login-circle-line"></i>
                    </button>

                    <div style="text-align:center; color:var(--text-secondary); font-size: 0.9rem;">
                        Don't have an account? <a href="<c:url value='/signup' />"
                            style="color:var(--primary); text-decoration:none; font-weight:600;">Sign up</a>
                    </div>
                </form>
            </div>

        </body>

        </html>