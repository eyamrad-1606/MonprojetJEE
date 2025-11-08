<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.util.Map" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Résultats de la recherche</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        th { background-color: #4CAF50; color: white; }
        tr:nth-child(even) { background-color: #f2f2f2; }
    </style>
</head>
<body>
<h2>Résultats de la recherche</h2>

<%
    String errorMessage = (String) request.getAttribute("errorMessage");
    if (errorMessage != null) {
%>
    <p style="color:red;"><%= errorMessage %></p>
<%
    } else {
        List<Map<String, Object>> trajets = (List<Map<String, Object>>) request.getAttribute("trajets");
        if (trajets == null || trajets.isEmpty()) {
%>
            <p>Aucun trajet trouvé pour ces critères.</p>
<%
        } else {
%>
            <table>
                <tr>
                    <th>Départ</th>
                    <th>Arrivée</th>
                    <th>Date</th>
                    <th>Heure</th>
                    <th>Places disponibles</th>
                    <th>Action</th>
                </tr>
<%
            for (Map<String, Object> trajet : trajets) {
%>
                <tr>
                    <td><%= trajet.get("lieu_depart") %></td>
                    <td><%= trajet.get("lieu_arrivee") %></td>
                    <td><%= trajet.get("date") %></td>
                    <td><%= trajet.get("heure") %></td>
                    <td><%= trajet.get("places") %></td>
                    <td>
            <form action="reserver-trajet" method="post">
                <input type="hidden" name="trajet_id" value="<%= trajet.get("id") %>">
                <input type="submit" value="Réserver">
            </form>
        </td>
                    
                </tr>
<%
            }
%>
            </table>
<%
        }
    }
%>

<a href="rechercher_trajet.jsp">← Nouvelle recherche</a>
</body>
</html>
