package com.deloitte.flight.exception;

public class SeatNotAvailableException extends RuntimeException {
    private final String flightNo;
    private final int availableSeats;

    public SeatNotAvailableException(String flightNo, int availableSeats) {
        super("Only " + availableSeats + " seats available for flight " + flightNo + ".");
        this.flightNo = flightNo;
        this.availableSeats = availableSeats;
    }

    public String getFlightNo() {
        return flightNo;
    }

    public int getAvailableSeats() {
        return availableSeats;
    }
}
