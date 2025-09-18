package com.example.app;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class AppTest {
    @Test
    void add_shouldSumTwoNumbers() {
        assertEquals(5, App.add(2,3));
    }
}
