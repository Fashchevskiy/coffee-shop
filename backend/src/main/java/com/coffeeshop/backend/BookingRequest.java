package com.coffeeshop.backend;

import jakarta.validation.constraints.*;
import java.time.LocalDate;

public record BookingRequest(
        @NotBlank @Size(max = 100) String name,
        @NotNull @FutureOrPresent LocalDate bookingDate,
        @NotNull @Min(1) @Max(10) Integer guests) {
}