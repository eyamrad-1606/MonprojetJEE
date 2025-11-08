package web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/envoyer-message")
public class EnvoyerMessageServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("connexion.jsp");
            return;
        }

        int expediteurId = (int) session.getAttribute("userId");
        String destinataireIdStr = request.getParameter("destinataire_id");
        String contenu = request.getParameter("contenu");

        if (destinataireIdStr == null || contenu == null || contenu.trim().isEmpty()) {
            response.sendRedirect("mes-reservations?erreur=champs");
            return;
        }

        try {
            int destinataireId = Integer.parseInt(destinataireIdStr);

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/covoiturage", "root", "");

            String sql = "INSERT INTO message (expediteur_id, destinataire_id, contenu) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, expediteurId);
            ps.setInt(2, destinataireId);
            ps.setString(3, contenu);

            ps.executeUpdate();

            ps.close();
            con.close();

            // Rediriger vers les messages reçus ou réservations
            response.sendRedirect("mes-reservations?message=envoye");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("mes-reservations?erreur=exception");
        }
    }
}
