<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Passenger Details | FluxAir</title>

  <link rel="stylesheet" href="<c:url value='/resources/css/style.css' />" />
  <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet" />

  <style>
    .field-error { color:#DA291C; font-size:0.9rem; margin-top:0.35rem; }
    .input-invalid { border-color:#DA291C !important; }
    .card { padding: 1.25rem; border-radius: 12px; background: rgba(255,255,255,0.06); border: 1px solid rgba(255,255,255,0.10); margin-bottom: 1rem; }
    .grid { display:grid; grid-template-columns: 1fr 1fr; gap: 1rem; }
    .input-group label { display:block; margin-bottom: 0.4rem; }
  </style>
</head>

<body>
<nav>
  <div class="logo">
    <a href="<c:url value='/' />" style="text-decoration:none; color:inherit; display:flex; align-items:center; gap:0.5rem;">
      <i class="ri-plane-fill"></i> FluxAir
    </a>
  </div>
  <div class="nav-links">
    <a href="javascript:history.back()"><i class="ri-arrow-left-line"></i> Back</a>
  </div>
</nav>

<main class="main-container">
  <div class="glass-panel" style="max-width:900px; padding: 3rem;">

    <div style="text-align:center; margin-bottom: 2rem;">
      <h2 style="font-size: 2.2rem; margin-bottom:0.5rem;">Passenger details</h2>
      <p style="color:var(--text-secondary); margin:0;">
        Flight <strong><c:out value="${bookingForm.flightNo}" /></strong>
        <c:if test="${not empty bookingForm.journeyDate}">
          , Date <strong><c:out value="${bookingForm.journeyDate}" /></strong>
        </c:if>
        , Passengers <strong><c:out value="${bookingForm.passengerCount}" /></strong>
      </p>
    </div>

    <c:if test="${empty bookingForm.passengers}">
      <div class="field-error" style="margin-bottom:1rem;">
        Passenger list is missing. Please go back and click “Continue”.
      </div>
    </c:if>

    <form:form action="${pageContext.request.contextPath}/book/confirm"
               method="POST"
               modelAttribute="bookingForm">

      <%-- keep booking context across steps --%>
      <form:hidden path="flightNo" />
      <form:hidden path="journeyDate" />
      <form:hidden path="passengerCount" />

      <%-- global errors --%>
      <form:errors path="*" cssClass="field-error" element="div" />

      <c:forEach var="p" items="${bookingForm.passengers}" varStatus="s">
        <div class="card">
          <h3 style="margin:0 0 1rem 0;">Passenger ${s.index + 1}</h3>

          <div class="grid">
            <div class="input-group">
              <label for="pfn${s.index}">First name</label>
              <form:input id="pfn${s.index}"
                          path="passengers[${s.index}].firstName"
                          required="required"
                          cssErrorClass="input-invalid" />
              <form:errors path="passengers[${s.index}].firstName" cssClass="field-error" element="div" />
            </div>

            <div class="input-group">
              <label for="pln${s.index}">Last name</label>
              <form:input id="pln${s.index}"
                          path="passengers[${s.index}].lastName"
                          required="required"
                          cssErrorClass="input-invalid" />
              <form:errors path="passengers[${s.index}].lastName" cssClass="field-error" element="div" />
            </div>

            <div class="input-group">
              <label for="pem${s.index}">Email</label>
              <form:input id="pem${s.index}"
                          path="passengers[${s.index}].email"
                          type="email"
                          required="required"
                          cssErrorClass="input-invalid" />
              <form:errors path="passengers[${s.index}].email" cssClass="field-error" element="div" />
            </div>

            <div class="input-group">
              <label for="pag${s.index}">Age</label>
              <form:input id="pag${s.index}"
                          path="passengers[${s.index}].age"
                          type="number"
                          min="1"
                          max="120"
                          required="required"
                          cssErrorClass="input-invalid" />
              <form:errors path="passengers[${s.index}].age" cssClass="field-error" element="div" />
            </div>

            <div class="input-group">
              <label for="pgn${s.index}">Gender</label>
              <form:select id="pgn${s.index}"
                           path="passengers[${s.index}].gender"
                           cssErrorClass="input-invalid">
                <form:option value="" label="Select gender" />
                <form:option value="MALE" label="Male" />
                <form:option value="FEMALE" label="Female" />
                <form:option value="OTHER" label="Other" />
              </form:select>
              <form:errors path="passengers[${s.index}].gender" cssClass="field-error" element="div" />
            </div>

            <div class="input-group">
              <label for="pps${s.index}">Passport (optional)</label>
              <form:input id="pps${s.index}"
                          path="passengers[${s.index}].passport"
                          cssErrorClass="input-invalid" />
              <form:errors path="passengers[${s.index}].passport" cssClass="field-error" element="div" />
              <div style="color:var(--text-secondary); font-size:0.85rem; margin-top:0.35rem;">
                Optional for domestic travel.
              </div>
            </div>
          </div>
        </div>
      </c:forEach>

      <button type="submit" class="btn-primary" style="width:100%; padding: 1.2rem; font-size:1.1rem;">
        Confirm Booking <i class="ri-check-line"></i>
      </button>

    </form:form>
  </div>
</main>

</body>
</html>
