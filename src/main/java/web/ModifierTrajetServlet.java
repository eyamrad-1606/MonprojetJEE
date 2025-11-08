package web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/modifier-trajet")
public class ModifierTrajetServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            // 🔹 Récupération des paramètres du formulaire
            int id = Integer.parseInt(request.getParameter("id"));
            String lieuDepart = request.getParameter("lieu_depart");
            String lieuArrivee = request.getParameter("lieu_arrivee");
            String date = request.getParameter("date");
            String heure = request.getParameter("heure");

            // 🔹 Connexion à la base de données
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/covoiturage", "root", ""
            );

            // 🔹 Requête SQL UPDATE
            String sql = "UPDATE trajet SET lieu_depart = ?, lieu_arrivee = ?, date = ?, heure = ? WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, lieuDepart);
            ps.setString(2, lieuArrivee);
            ps.setString(3, date);
            ps.setString(4, heure);
            ps.setInt(5, id);

            // 🔹 Exécution
            ps.executeUpdate();

            // 🔹 Fermeture de la connexion
            ps.close();
            con.close();

            // 🔹 Redirection vers la liste des trajets
            response.sendRedirect("mes-trajets");

        } catch (Exception e) {
            e.printStackTrace();
            // 🔴 En cas d'erreur, redirection avec un message
            response.sendRedirect("modifier-trajet.jsp?id=" + request.getParameter("id") + "&erreur=1");
        }
    }
}
