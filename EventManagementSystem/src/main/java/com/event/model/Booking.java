package com.event.model;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name="bookings")
public class Booking {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    
    @ManyToOne
    @JoinColumn(name="user_id")
    private User user;
    
    @ManyToOne
    @JoinColumn(name="event_id")
    private Event event;
    
    @Column(name="tickets_booked")
    private int ticketsBooked;
    
    @Column(name="total_price")
    private double totalPrice;
    
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name="booking_date")
    private Date bookingDate;

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }
    public Event getEvent() { return event; }
    public void setEvent(Event event) { this.event = event; }
    public int getTicketsBooked() { return ticketsBooked; }
    public void setTicketsBooked(int ticketsBooked) { this.ticketsBooked = ticketsBooked; }
    public double getTotalPrice() { return totalPrice; }
    public void setTotalPrice(double totalPrice) { this.totalPrice = totalPrice; }
    public Date getBookingDate() { return bookingDate; }
    public void setBookingDate(Date bookingDate) { this.bookingDate = bookingDate; }
}
