package com.example.service;

import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class CoefficientService {
    public String formatCoefficient(String module, String coeff) {
        if (module == null || module.isBlank()) module = "inconnu";
        if (coeff == null || coeff.isBlank()) coeff = "?";
        return "Coefficient du module " + module + " via IoC: " + coeff;
    }

    public String defaultMessage() {
        return "Bienvenue — injecté via CDI : Coefficient non fourni.";
    }
}
