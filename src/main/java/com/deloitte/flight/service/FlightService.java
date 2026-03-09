package com.deloitte.flight.service;

import com.deloitte.flight.model.Flight;
import java.util.List;

public interface FlightService {
    void addFlight(Flight flight);

    List<Flight> getAllFlights();

    List<Flight> searchFlights(String source, String destination);

    Flight getFlightByNo(String flightNo);
}
