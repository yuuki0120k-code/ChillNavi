package servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import common.SpotDAO;

@WebServlet("/CrowdUpdateServlet")
public class CrowdUpdateServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        SpotDAO spotDAO = new SpotDAO(); 
        HttpSession session = request.getSession();


        String idStr = request.getParameter("id");
        String changeStr = request.getParameter("change");
        String action = request.getParameter("action");


        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect("index.jsp");
            return;
        }

        try {
            int id = Integer.parseInt(idStr);
            

            if ("reset".equals(action)) {
                spotDAO.resetCrowdLevel(id);
                session.removeAttribute("usingSpotId");
                response.sendRedirect("DetailServlet?id=" + id + "&admin=true");
                return; 
            }


            if (changeStr != null && !changeStr.isEmpty()) {
                int change = Integer.parseInt(changeStr);
                spotDAO.updateCrowdLevel(id, change);
                
                if (change > 0) {
                    session.setAttribute("usingSpotId", id);
                } else {
                    session.removeAttribute("usingSpotId");
                }
            }
            

            response.sendRedirect("DetailServlet?id=" + id);
            
        } catch (NumberFormatException e) {

            e.printStackTrace();
            response.sendRedirect("index.jsp");
        }
    }
}