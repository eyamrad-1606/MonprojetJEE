package web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;


@WebServlet("/reserver-trajet")
public class ReserverServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idTrajetStr = request.getParameter("id_trajet");
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("connexion.jsp");
            return;
        }

        if (idTrajetStr == null || idTrajetStr.isEmpty()) {
            response.sendRedirect("rechercher_trajet.jsp?error=Paramètre id_trajet manquant");
            return;
        }

        int idTrajet = Integer.parseInt(idTrajetStr);

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/covoiturage", "root", "");

            // Vérifier que des places sont disponibles
            PreparedStatement psCheck = con.prepareStatement("SELECT places FROM trajet WHERE id = ?");
            psCheck.setInt(1, idTrajet);
            ResultSet rs = psCheck.executeQuery();
            if (!rs.next() || rs.getInt("places") <= 0) {
                con.close();
                response.sendRedirect("rechercher_trajet.jsp?error=Plus de places disponibles pour ce trajet.");
                return;
            }

            // Insérer la réservation
            PreparedStatement psInsert = con.prepareStatement(
                    "INSERT INTO reservation(utilisateur_id, trajet_id) VALUES (?, ?)"
            );
            psInsert.setInt(1, userId);
            psInsert.setInt(2, idTrajet);
            psInsert.executeUpdate();

            // Mettre à jour les places disponibles
            PreparedStatement psUpdate = con.prepareStatement(
                    "UPDATE trajet SET places = places - 1 WHERE id = ?"
            );
            psUpdate.setInt(1, idTrajet);
            psUpdate.executeUpdate();

            con.close();

            // Rediriger vers la page des réservations
            response.sendRedirect("mes-reservations?success=Réservation réussie");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("rechercher_trajet.jsp?error=Erreur lors de la réservation");
        }
    }
}
