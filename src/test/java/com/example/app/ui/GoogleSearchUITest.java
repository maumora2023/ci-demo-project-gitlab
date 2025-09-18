package com.example.app.ui;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.condition.EnabledIfSystemProperty;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import io.github.bonigarcia.wdm.WebDriverManager;

import static org.junit.jupiter.api.Assertions.*;

public class GoogleSearchUITest {

    @Test
    @EnabledIfSystemProperty(named = "runUi", matches = "true")
    void openGoogle_headless() {
        WebDriverManager.chromedriver().setup();
        WebDriver driver = new ChromeDriver();
        try {
            driver.get("https://www.google.com");
            assertTrue(driver.getTitle().toLowerCase().contains("google"));
        } finally {
            driver.quit();
        }
    }
}
