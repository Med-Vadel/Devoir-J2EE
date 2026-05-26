package com.example.servlet;

import com.example.service.CoefficientService;
import jakarta.inject.Inject;
import jakarta.enterprise.inject.spi.CDI;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "CoefficientServlet", urlPatterns = "/coefficient")
public class CoefficientServlet extends HttpServlet {

    @Inject
    private CoefficientService coefficientService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (coefficientService == null) {
            try {
                coefficientService = CDI.current().select(CoefficientService.class).get();
            } catch (Exception ex) {
                coefficientService = new CoefficientService();
            }
        }
        String module = request.getParameter("module");
        String coeff = request.getParameter("coeff");
        String message;
        if (module == null && coeff == null) {
            message = coefficientService.defaultMessage();
        } else {
            message = coefficientService.formatCoefficient(module, coeff);
        }
        request.setAttribute("message", message);
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        doGet(request, response);
    }
}
