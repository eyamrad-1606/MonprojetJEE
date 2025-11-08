<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, jakarta.servlet.http.*, jakarta.servlet.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title></title>
   
</head>
<body>
    <form action="reserver" method="post">
    <h2>Réserver un trajet</h2>
    ID du trajet : <input type="number" name="trajet_id" required><br>
    <input type="submit" value="Réserver">
</form>

</body>
</html>