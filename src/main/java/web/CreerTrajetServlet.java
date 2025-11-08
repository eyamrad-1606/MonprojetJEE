package web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.*;

@WebServlet("/creer-trajet")
public class CreerTrajetServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int conducteurId = (int) request.getSession().getAttribute("userId");
        String lieuDepart = request.getParameter("lieu_depart");
        String lieuArrivee = request.getParameter("lieu_arrivee");
        String date = request.getParameter("date");
        String heure = request.getParameter("heure");
        int places = Integer.parseInt(request.getParameter("places"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/covoiturage", "root", "");
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO trajet(conducteur_id, lieu_depart, lieu_arrivee, date, heure, places) VALUES (?, ?, ?, ?, ?, ?)");
            ps.setInt(1, conducteurId);
            ps.setString(2, lieuDepart);
            ps.setString(3, lieuArrivee);
            ps.setString(4, date);
            ps.setString(5, heure);
            ps.setInt(6, places);
            ps.executeUpdate();

            response.getWriter().println("Trajet créé avec succès.");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Erreur : " + e.getMessage());
        }
    }
}
