package web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/mes-trajets")
public class MesTrajetsServlet extends HttpServlet {

    public static class Trajet {
        public int id;
        public String depart;
        public String arrivee;
        public java.sql.Date date;
        public java.sql.Time heure;
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("connexion.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");
        List<Trajet> trajets = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/covoiturage", "root", "");

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM trajet WHERE conducteur_id = ?");
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Trajet t = new Trajet();
                t.id = rs.getInt("id");
                t.depart = rs.getString("lieu_depart");
                t.arrivee = rs.getString("lieu_arrivee");
                t.date = rs.getDate("date");
                t.heure = rs.getTime("heure");
                trajets.add(t);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("trajets", trajets);
        request.getRequestDispatcher("mes_trajets.jsp").forward(request, response);
    }
}
