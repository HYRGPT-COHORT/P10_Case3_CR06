package com.deloitte.flight.dao;

import com.deloitte.flight.model.Ticket;

import java.util.List;

public interface TicketDao {
    void addTicket(Ticket ticket);

    List<Ticket> getTicketsByPnr(String pnrNo);
}
