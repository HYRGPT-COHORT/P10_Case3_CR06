package com.deloitte.flight.dao;

import com.deloitte.flight.model.Flight;
import java.util.List;

public interface FlightDao {
    void addFlight(Flight flight);
    List<Flight> getAllFlights();
    List<Flight> searchFlights(String source, String destination);
    Flight getFlightByNo(String flightNo);

    int deductSeatCapacity(String flightNo, int seatsToDeduct);
    void addSeatCapacity(String flightNo, int seatsToAdd);
	void updateSeatCapacity(String flightNo, int seatsToDeduct);
}