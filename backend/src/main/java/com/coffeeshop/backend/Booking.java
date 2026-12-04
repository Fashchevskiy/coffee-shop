package com.coffeeshop.backend;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "bookings")
public class Booking {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    private String name;
    private LocalDate bookingDate;   // у базі це booking_date
    private Integer guests;

    protected Booking() {
    }

    public Booking(String name, LocalDate bookingDate, Integer guests) {
        this.name = name;
        this.bookingDate = bookingDate;
        this.guests = guests;
    }

    public Integer getId() { return id; }
    public String getName() { return name; }
    public LocalDate getBookingDate() { return bookingDate; }
    public Integer getGuests() { return guests; }
}