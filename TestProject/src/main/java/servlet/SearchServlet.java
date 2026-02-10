package servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession; // 追加

import common.SpotDAO;
import common.SpotDTO;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("--- 検索開始（条件復元ロジック有効） ---");
        HttpSession session = request.getSession();

  
        String category = request.getParameter("category");
        String sort = request.getParameter("sort");
        String hasWifi = request.getParameter("hasWifi");
        String hasSocket = request.getParameter("hasSocket");
        String foodAllowed = request.getParameter("foodAllowed");
        String hasTable = request.getParameter("hasTable");
        String needsPermission = request.getParameter("needsPermission");

        
        
        boolean isBackAction = "全て".equals(category) && 
                              request.getParameter("hasWifi") == null && 
                              request.getParameter("hasSocket") == null;

        if (isBackAction && session.getAttribute("prevCategory") != null) {

            category = (String) session.getAttribute("prevCategory");
            sort = (String) session.getAttribute("prevSort");
            hasWifi = (String) session.getAttribute("prevHasWifi");
            hasSocket = (String) session.getAttribute("prevHasSocket");
            foodAllowed = (String) session.getAttribute("prevFoodAllowed");
            hasTable = (String) session.getAttribute("prevHasTable");
            needsPermission = (String) session.getAttribute("prevNeedsPermission");
            System.out.println("セッションから検索条件を復元しました。");
        } else {

            session.setAttribute("prevCategory", category);
            session.setAttribute("prevSort", sort);
            session.setAttribute("prevHasWifi", hasWifi);
            session.setAttribute("prevHasSocket", hasSocket);
            session.setAttribute("prevFoodAllowed", foodAllowed);
            session.setAttribute("prevHasTable", hasTable);
            session.setAttribute("prevNeedsPermission", needsPermission);
            System.out.println("新しい検索条件をセッションに保存しました。");
        }


        String searchCategory = category;
        if ("全て".equals(category) || category == null) { 
            searchCategory = ""; 
        }


        SpotDAO dao = new SpotDAO();
        List<SpotDTO> spotList = dao.searchSpots(
            searchCategory, sort, hasWifi, hasSocket, foodAllowed, hasTable, needsPermission
        );


        request.setAttribute("spotList", spotList);
        request.getRequestDispatcher("userList.jsp").forward(request, response);
    }
}