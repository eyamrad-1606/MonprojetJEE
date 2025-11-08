package web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;


@WebServlet("/rechercher-trajet")
public class RechercherTrajetServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String depart = request.getParameter("lieu_depart");
        String arrivee = request.getParameter("lieu_arrivee");

        List<Map<String, Object>> trajets = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/covoiturage", "root", "");

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM trajet WHERE lieu_depart = ? AND lieu_arrivee = ? AND places > 0"
            );
            ps.setString(1, depart);
            ps.setString(2, arrivee);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> trajet = new HashMap<>();
                trajet.put("id", rs.getInt("id"));
                trajet.put("lieu_depart", rs.getString("lieu_depart"));
                trajet.put("lieu_arrivee", rs.getString("lieu_arrivee"));
                trajet.put("date", rs.getDate("date"));
                trajet.put("heure", rs.getTime("heure"));
                trajet.put("places", rs.getInt("places"));
                trajets.add(trajet);
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("trajets", trajets);
        request.getRequestDispatcher("rechercher_trajet.jsp").forward(request, response);
    }
}
