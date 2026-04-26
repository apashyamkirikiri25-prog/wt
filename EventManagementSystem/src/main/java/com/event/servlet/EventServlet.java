package com.event.servlet;

import com.event.dao.EventDAO;
import com.event.model.Event;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/EventServlet")
public class EventServlet extends HttpServlet {
    private EventDAO eventDAO = new EventDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("list".equals(action)) {
            List<Event> list = eventDAO.getAllEvents();
            request.setAttribute("events", list);
            request.getRequestDispatcher("catalog.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            Event event = new Event();
            event.setTitle(request.getParameter("title"));
            event.setDescription(request.getParameter("description"));
            event.setEventDate(request.getParameter("date"));
            event.setLocation(request.getParameter("location"));
            event.setPrice(Double.parseDouble(request.getParameter("price")));
            event.setAvailableSeats(Integer.parseInt(request.getParameter("seats")));
            
            eventDAO.saveEvent(event);
            response.sendRedirect("admin.jsp");
        }
    }
}
