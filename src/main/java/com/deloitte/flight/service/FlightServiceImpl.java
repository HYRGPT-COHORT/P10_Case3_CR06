package com.deloitte.flight.service;

import com.deloitte.flight.dao.FlightDao;
import com.deloitte.flight.model.Flight;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class FlightServiceImpl implements FlightService {

    @Autowired
    private FlightDao flightDao;

    @Override
    public void addFlight(Flight flight) {
        flightDao.addFlight(flight);
    }

    @Override
    public List<Flight> getAllFlights() {
        return flightDao.getAllFlights();
    }

    @Override
    public List<Flight> searchFlights(String source, String destination) {
        return flightDao.searchFlights(source, destination);
    }

    @Override
    public Flight getFlightByNo(String flightNo) {
        return flightDao.getFlightByNo(flightNo);
    }
}
