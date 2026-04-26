package com.event.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

// Week 12: JavaScript + Servlet integration without page refresh using AJAX/fetch
@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            String eventId = request.getParameter("eventId");
            // In a real app, you would sync this with server-side session or database
            System.out.println("Item added to server cart: Event ID " + eventId);
            
            response.setContentType("application/json");
            response.getWriter().write("{\"status\":\"success\", \"message\":\"Cart updated on server\"}");
        }
    }
}
