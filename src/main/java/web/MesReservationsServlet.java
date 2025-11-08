package web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

import java.sql.*;
import java.util.*;

@WebServlet("/mes-reservations")
public class MesReservationsServlet extends HttpServlet {

    public static class ReservationInfo {
        public int trajetId;
        public String lieuDepart;
        public String lieuArrivee;
        public Date date;
        public Time heure;
        public Timestamp dateReservation;
        public String conducteurNom;
        public int conducteurId;
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("connexion.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        List<ReservationInfo> reservations = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/covoiturage", "root", "");

            String sql = "SELECT r.trajet_id, t.lieu_depart, t.lieu_arrivee, t.date, t.heure, r.date_reservation, u.nom AS conducteur_nom, u.id AS conducteur_id " +
                         "FROM reservation r " +
                         "JOIN trajet t ON r.trajet_id = t.id " +
                         "JOIN utilisateur u ON t.conducteur_id = u.id " +
                         "WHERE r.utilisateur_id = ?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ReservationInfo r = new ReservationInfo();
                r.trajetId = rs.getInt("trajet_id");
                r.lieuDepart = rs.getString("lieu_depart");
                r.lieuArrivee = rs.getString("lieu_arrivee");
                r.date = rs.getDate("date");
                r.heure = rs.getTime("heure");
                r.dateReservation = rs.getTimestamp("date_reservation");
                r.conducteurNom = rs.getString("conducteur_nom");
                r.conducteurId = rs.getInt("conducteur_id");

                reservations.add(r);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("reservations", reservations);
        request.getRequestDispatcher("mes_reservations.jsp").forward(request, response);
    }
}
