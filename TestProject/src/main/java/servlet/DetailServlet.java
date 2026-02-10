package servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import common.SpotDAO;
import common.SpotDTO;

@WebServlet("/DetailServlet")
public class DetailServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect("index.jsp");
            return;
        }

        try {
            int id = Integer.parseInt(idParam);
            SpotDAO dao = new SpotDAO();
            SpotDTO spot = dao.getSpotById(id);

            if (spot != null) {
                request.setAttribute("spot", spot);
                request.getRequestDispatcher("detail.jsp").forward(request, response);
            } else {
                response.sendRedirect("index.jsp");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("index.jsp");
        }
    }
}