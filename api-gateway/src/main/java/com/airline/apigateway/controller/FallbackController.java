package com.airline.apigateway.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import reactor.core.publisher.Mono;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/fallback")
public class FallbackController {

    @GetMapping("/user-service")
    public Mono<ResponseEntity<Map<String, Object>>> userServiceFallback() {
        Map<String, Object> response = new HashMap<>();
        response.put("message", "User service is temporarily unavailable");
        response.put("status", "SERVICE_UNAVAILABLE");
        return Mono.just(ResponseEntity.serviceUnavailable().body(response));
    }

    @GetMapping("/flight-service")
    public Mono<ResponseEntity<Map<String, Object>>> flightServiceFallback() {
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Flight service is temporarily unavailable");
        response.put("status", "SERVICE_UNAVAILABLE");
        return Mono.just(ResponseEntity.serviceUnavailable().body(response));
    }

    @GetMapping("/booking-service")
    public Mono<ResponseEntity<Map<String, Object>>> bookingServiceFallback() {
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Booking service is temporarily unavailable");
        response.put("status", "SERVICE_UNAVAILABLE");
        return Mono.just(ResponseEntity.serviceUnavailable().body(response));
    }

    @GetMapping("/payment-service")
    public Mono<ResponseEntity<Map<String, Object>>> paymentServiceFallback() {
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Payment service is temporarily unavailable");
        response.put("status", "SERVICE_UNAVAILABLE");
        return Mono.just(ResponseEntity.serviceUnavailable().body(response));
    }

    @GetMapping("/notification-service")
    public Mono<ResponseEntity<Map<String, Object>>> notificationServiceFallback() {
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Notification service is temporarily unavailable");
        response.put("status", "SERVICE_UNAVAILABLE");
        return Mono.just(ResponseEntity.serviceUnavailable().body(response));
    }
}
