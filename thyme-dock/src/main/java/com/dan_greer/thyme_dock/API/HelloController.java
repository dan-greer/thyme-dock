package com.dan_greer.thyme_dock.API;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;


@RestController
public class HelloController {
    @GetMapping("/")
    public String getGreeting() {
        return "Greetings from Spring Boot!";
    }
}