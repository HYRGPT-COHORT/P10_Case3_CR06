package com.deloitte.flight.form;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;

import javax.validation.Valid;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Min;
import javax.validation.constraints.Max;


public class BookingForm {

    @NotBlank(message = "Flight number is required")
    private String flightNo;

    @NotNull(message = "Journey date is required")
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate journeyDate;

    @NotNull(message = "Number of passengers is required")
    @Min(value = 1, message = "Minimum 1 passenger")
    @Max(value = 20, message = "Maximum 20 passengers")
    private Integer passengerCount;

    @Valid
    private List<PassengerForm> passengers = new ArrayList<>();

    public String getFlightNo() { return flightNo; }
    public void setFlightNo(String flightNo) { this.flightNo = flightNo; }

    public LocalDate getJourneyDate() { return journeyDate; }
    public void setJourneyDate(LocalDate journeyDate) { this.journeyDate = journeyDate; }

    public Integer getPassengerCount() { return passengerCount; }
    public void setPassengerCount(Integer passengerCount) { this.passengerCount = passengerCount; }

    public List<PassengerForm> getPassengers() { return passengers; }
    public void setPassengers(List<PassengerForm> passengers) { this.passengers = passengers; }
}
