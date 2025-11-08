package web;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/supprimer-trajet") // ✅ MAPPING ICI
public class SupprimerTrajetServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect("mes-trajets");
            return;
        }

        try {
            int trajetId = Integer.parseInt(idStr);
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/covoiturage", "root", "");

            PreparedStatement ps = con.prepareStatement("DELETE FROM trajet WHERE id = ?");
            ps.setInt(1, trajetId);
            ps.executeUpdate();

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("mes-trajets");
    }
}

