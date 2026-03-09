<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Booking Details | FluxAir</title>

<link rel="stylesheet" href="<c:url value='/resources/css/style.css' />">
<link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">

<style>
.field-error { color:#DA291C; font-size:0.9rem; margin-top:0.35rem; }
.input-invalid { border-color:#DA291C !important; }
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
    <a href="javascript:history.back()"><i class="ri-arrow-left-line"></i> Back to Flights</a>
  </div>
</nav>

<main class="main-container">
  <div class="glass-panel" style="max-width:700px; padding: 3rem;">

    <div style="text-align:center; margin-bottom: 2.5rem;">
      <h2 style="font-size: 2.2rem; margin-bottom:0.5rem;">Complete your booking</h2>

      <p style="color:var(--text-secondary);">
        Flight
        <strong>
          <c:out value="${not empty bookingForm.flightNo ? bookingForm.flightNo : flightNo}" />
        </strong>
        is almost yours. Confirm booking details below.
      </p>
      <p style="color:var(--text-secondary); margin-top:0.4rem;">
        Available Seats: <strong><c:out value="${availableSeats}" /></strong>
      </p>
    </div>

    <%-- Booking Form (Step 1): journey date + passenger count --%>
    <c:if test="${not empty param.error}">
      <div style="background: rgba(239, 68, 68, 0.12); border: 1px solid rgba(239, 68, 68, 0.35); color: #ef4444; padding: 0.8rem 1rem; border-radius: 8px; margin-bottom: 1rem;">
        <i class="ri-error-warning-line"></i> ${param.error}
      </div>
    </c:if>

    <form:form action="${pageContext.request.contextPath}/book/check"
               method="POST"
               modelAttribute="bookingForm">

      <%-- Make sure your controller pre-populates bookingForm.flightNo --%>
      <form:hidden path="flightNo" />
      <form:errors path="flightNo" cssClass="field-error" element="div" />

      <%-- Global validation errors (optional) --%>
      <form:errors path="*" cssClass="field-error" element="div" />

      <div style="display:grid; grid-template-columns: 1fr 1fr; gap:1.5rem; margin-bottom: 1.5rem;">

        <div class="input-group">
          <label for="journeyDate">Journey Date</label>
          <form:input id="journeyDate"
                      path="journeyDate"
                      type="date"
                      required="required"
                      cssErrorClass="input-invalid" />
          <form:errors path="journeyDate" cssClass="field-error" element="div" />
        </div>

        <div class="input-group">
          <label for="passengerCount">Number of Passengers</label>
          <form:input id="passengerCount"
                      path="passengerCount"
                      type="number"
                      min="1"
                      max="20"
                      required="required"
                      cssErrorClass="input-invalid" />
          <form:errors path="passengerCount" cssClass="field-error" element="div" />

          <div style="color:var(--text-secondary); font-size:0.85rem; margin-top:0.35rem;">
            Max 20 passengers per booking.
          </div>
        </div>

      </div>

      <div style="background: rgba(16, 185, 129, 0.1); border: 1px dashed rgba(16, 185, 129, 0.5);
                  padding: 1.5rem; border-radius: 12px; margin-bottom: 2rem; display:flex; gap:1rem; align-items:center;">
        <i class="ri-shield-check-fill" style="font-size:2rem; color:#10b981;"></i>
        <p style="font-size:0.9rem; margin:0;">
          Your data is strictly protected. By proceeding, you agree to our Terms of Service and Privacy Policy.
        </p>
      </div>

      <button type="submit" class="btn-primary" style="width:100%; padding: 1.2rem; font-size:1.1rem;">
        Continue to Passenger Details <i class="ri-arrow-right-line"></i>
      </button>

    </form:form>

  </div>
</main>

</body>
</html>
