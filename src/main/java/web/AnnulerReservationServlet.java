package web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/annuler-reservation")
public class AnnulerReservationServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("connexion.jsp");
            return;
        }

        int utilisateurId = (Integer) session.getAttribute("userId");
        int trajetId = Integer.parseInt(request.getParameter("trajet_id"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/covoiturage", "root", "");

            // 1. Supprimer la réservation
            PreparedStatement deleteReservation = con.prepareStatement(
                "DELETE FROM reservation WHERE utilisateur_id = ? AND trajet_id = ? LIMIT 1");
            deleteReservation.setInt(1, utilisateurId);
            deleteReservation.setInt(2, trajetId);
            int rowsAffected = deleteReservation.executeUpdate();

            // 2. Si la réservation a bien été supprimée, augmenter le nombre de places
            if (rowsAffected > 0) {
                PreparedStatement updateTrajet = con.prepareStatement(
                    "UPDATE trajet SET places = places + 1 WHERE id = ?");
                updateTrajet.setInt(1, trajetId);
                updateTrajet.executeUpdate();
                updateTrajet.close();
            }

            deleteReservation.close();
            con.close();

            // Retour à la page des réservations
            response.sendRedirect("mes-reservations");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Erreur lors de l’annulation : " + e.getMessage());
        }
    }
}
