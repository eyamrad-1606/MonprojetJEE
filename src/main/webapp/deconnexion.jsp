<%
    // Invalider la session pour déconnecter l'utilisateur
    if (session != null) {
        session.invalidate();
    }
    // Rediriger vers la page de connexion
    response.sendRedirect("connexion.jsp");
%>
