<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Inscription</title>
<style>
    <%-- Tu peux copier le style CSS depuis auth.jsp ici si tu veux garder la même apparence --%>
</style>
</head>
<body>
    <div class="login-container">
        <div class="login-header">
            <h2>Inscription</h2>
            <p>Créez votre compte</p>
        </div>

        <form method="POST" action="<%= request.getContextPath() %>/registerServlet" class="login-form">
            <div class="form-group">
                <label for="login">Identifiant</label>
                <input type="text" id="login" name="login" placeholder="Entrez un identifiant" required>
            </div>

            <div class="form-group">
                <label for="pwd">Mot de passe</label>
                <input type="password" id="pwd" name="pwd" placeholder="Entrez un mot de passe" required>
            </div>

            <button type="submit" class="submit-btn">S'inscrire</button>
        </form>

        <div class="login-footer">
            <p>Déjà inscrit ? <a href="auth.jsp">Se connecter</a></p>
        </div>
    </div>
</body>
</html>
