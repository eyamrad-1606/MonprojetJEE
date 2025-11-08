package web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/connexion")
public class ConnexionServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String motDePasse = request.getParameter("mot_de_passe");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/covoiturage", "root", "");
            
            // Récupère l'id ET le nom pour afficher dans le dashboard
            PreparedStatement ps = con.prepareStatement("SELECT id, nom FROM utilisateur WHERE email=? AND mot_de_passe=?");
            ps.setString(1, email);
            ps.setString(2, motDePasse);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int userId = rs.getInt("id");
                String nom = rs.getString("nom");

                // Stocke les infos dans la session
                HttpSession session = request.getSession();
                session.setAttribute("userId", userId);
                session.setAttribute("nom", nom);

                // Redirection vers le dashboard
                response.sendRedirect("dashboard.jsp");
            } else {
                // Retour sur la page de connexion avec message d'erreur
                request.setAttribute("erreur", "Email ou mot de passe incorrect.");
                request.getRequestDispatcher("connexion.jsp").forward(request, response);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Erreur serveur : " + e.getMessage());
        }
    }
}

