<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page session="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %> 




<%
    Integer userId = (Integer) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect("connexion.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>📤 Messages envoyés</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        .message { border: 1px solid #ddd; padding: 10px; margin-bottom: 10px; border-radius: 5px; }
    </style>
</head>
<body>

<h2>📤 Vos messages envoyés</h2>

<c:choose>
    <c:when test="${empty messages}">
        <p>Vous n'avez envoyé aucun message.</p>
    </c:when>
    <c:otherwise>
        <c:forEach var="msg" items="${messages}">
            <div class="message">
                <p><strong>À :</strong> ${msg.destinataireNom}</p>
                <p><strong>Contenu :</strong> ${msg.contenu}</p>
                <p><em>Envoyé le :</em> ${msg.dateEnvoi}</p>
                <p><a href="conversation?avec=${msg.destinataireId}">🗨️ Voir la conversation</a></p>
            </div>
        </c:forEach>
    </c:otherwise>
</c:choose>

<p><a href="mes-reservations">⬅️ Retour</a></p>

</body>
</html>
