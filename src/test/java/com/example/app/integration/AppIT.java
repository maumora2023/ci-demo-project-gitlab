package com.example.app.integration;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class AppIT {
    @Test
    void integration_behaviourExample() {
        String env = System.getenv().getOrDefault("APP_ENV", "test");
        assertTrue(env.length() > 0, "APP_ENV should be defined or defaulted");
    }
}
