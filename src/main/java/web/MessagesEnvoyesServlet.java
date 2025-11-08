package web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/messages-envoyes")
public class MessagesEnvoyesServlet extends HttpServlet {

    public static class Message {
        public int id;
        public int destinataireId;
        public String destinataireNom;
        public String contenu;
        public Timestamp dateEnvoi;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("connexion.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        List<Message> messages = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/covoiturage", "root", ""
            );

            String sql = """
                SELECT m.id, m.destinataire_id, m.contenu, m.date_envoi, u.nom AS destinataire_nom
                FROM message m
                JOIN utilisateur u ON m.destinataire_id = u.id
                WHERE m.expediteur_id = ?
                ORDER BY m.date_envoi DESC
            """;

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Message msg = new Message();
                msg.id = rs.getInt("id");
                msg.destinataireId = rs.getInt("destinataire_id");
                msg.destinataireNom = rs.getString("destinataire_nom");
                msg.contenu = rs.getString("contenu");
                msg.dateEnvoi = rs.getTimestamp("date_envoi");
                messages.add(msg);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            // Optionnel : rediriger vers une page d'erreur ou afficher un message personnalisé
            request.setAttribute("erreur", "Impossible de charger les messages envoyés.");
        }

        request.setAttribute("messages", messages);
        request.getRequestDispatcher("messages_envoyes.jsp").forward(request, response);
    }
}
