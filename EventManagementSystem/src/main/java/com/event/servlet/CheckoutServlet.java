package com.event.servlet;

import com.event.dao.BookingDAO;
import com.event.dao.EventDAO;
import com.event.model.Booking;
import com.event.model.Event;
import com.event.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.Date;
import org.json.JSONArray;
import org.json.JSONObject;

// Week 13: Checkout/booking/order process using Servlets and JSP
@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {
    private BookingDAO bookingDAO = new BookingDAO();
    private EventDAO eventDAO = new EventDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String cartDataStr = request.getParameter("cartData");
        
        if(cartDataStr != null && !cartDataStr.isEmpty()) {
            JSONArray cartData = new JSONArray(cartDataStr);
            
            for(int i = 0; i < cartData.length(); i++) {
                JSONObject item = cartData.getJSONObject(i);
                int eventId = item.getInt("eventId");
                int quantity = item.getInt("quantity");
                double price = item.getDouble("price");
                
                Event event = eventDAO.getEventById(eventId);
                
                Booking booking = new Booking();
                booking.setUser(user);
                booking.setEvent(event);
                booking.setTicketsBooked(quantity);
                booking.setTotalPrice(price * quantity);
                booking.setBookingDate(new Date());
                
                bookingDAO.saveBooking(booking);
            }
        }
        
        // Return a simple success page
        response.setContentType("text/html");
        response.getWriter().println("<html><head><link rel='stylesheet' href='css/style.css'></head><body>");
        response.getWriter().println("<div class='container card'><h2>Booking Successful!</h2>");
        response.getWriter().println("<p>Your payment was processed and tickets are booked.</p>");
        response.getWriter().println("<a href='home.jsp' class='btn'>Back to Home</a></div>");
        response.getWriter().println("</body></html>");
    }
}
