<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect("connexion.jsp");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));
    String depart = "", arrivee = "", date = "", heure = "";
    
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/covoiturage", "root", "");

        PreparedStatement ps = con.prepareStatement("SELECT * FROM trajet WHERE id = ?");
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            depart = rs.getString("lieu_depart");
            arrivee = rs.getString("lieu_arrivee");
            date = rs.getString("date");
            heure = rs.getString("heure");
        }

        rs.close();
        ps.close();
        con.close();

    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Modifier trajet - Covoiturage</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #5a67d8;
            --primary-light: #818cf8;
            --primary-dark: #4c51bf;
            --secondary: #38b2ac;
            --success: #48bb78;
            --danger: #f56565;
            --warning: #ed8936;
            --light: #f7fafc;
            --dark: #2d3748;
            --gray: #718096;
            --gray-light: #e2e8f0;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--light);
            color: var(--dark);
            line-height: 1.6;
            padding: 2rem;
            display: flex;
            min-height: 100vh;
        }

        .sidebar {
            width: 280px;
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            padding: 1.5rem;
            margin-right: 2rem;
            height: fit-content;
        }

        .brand {
            display: flex;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1.5rem;
            border-bottom: 1px solid var(--gray-light);
        }

        .brand-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 0.75rem;
            font-size: 1.25rem;
        }

        .brand-name {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--primary-dark);
        }

        .user-profile {
            display: flex;
            align-items: center;
            margin-bottom: 2rem;
        }

        .user-avatar {
            width: 48px;
            height: 48px;
            background: linear-gradient(135deg, var(--secondary) 0%, var(--success) 100%);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 1.25rem;
            margin-right: 1rem;
        }

        .user-info {
            flex: 1;
        }

        .user-name {
            font-weight: 600;
            margin-bottom: 0.25rem;
        }

        .user-role {
            font-size: 0.75rem;
            color: var(--gray);
            background: var(--gray-light);
            padding: 0.25rem 0.5rem;
            border-radius: 999px;
            display: inline-block;
        }

        .nav-menu {
            list-style: none;
        }

        .nav-item {
            margin-bottom: 0.5rem;
        }

        .nav-link {
            display: flex;
            align-items: center;
            padding: 0.75rem 1rem;
            border-radius: 8px;
            color: var(--dark);
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .nav-link:hover {
            background: var(--gray-light);
        }

        .nav-link.active {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: white;
        }

        .nav-icon {
            margin-right: 1rem;
            width: 20px;
            text-align: center;
        }

        .nav-text {
            font-weight: 500;
        }

        .main-content {
            flex: 1;
            max-width: 600px;
        }

        .form-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            padding: 2rem;
            margin-bottom: 2rem;
        }

        .page-header {
            display: flex;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1.5rem;
            border-bottom: 1px solid var(--gray-light);
        }

        .page-header h2 {
            font-size: 1.75rem;
            font-weight: 600;
            color: var(--primary-dark);
        }

        .page-header i {
            margin-right: 1rem;
            color: var(--primary);
            font-size: 1.5rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: var(--dark);
        }

        .form-control {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 1px solid var(--gray-light);
            border-radius: 8px;
            font-family: 'Poppins', sans-serif;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(90, 103, 216, 0.1);
        }

        .form-row {
            display: flex;
            gap: 1.5rem;
        }

        .form-row .form-group {
            flex: 1;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 0.75rem 1.5rem;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            border: none;
        }

        .btn i {
            margin-right: 0.5rem;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(90, 103, 216, 0.3);
        }

        .btn-secondary {
            background: var(--gray-light);
            color: var(--dark);
            margin-right: 1rem;
        }

        .btn-secondary:hover {
            background: var(--gray);
            color: white;
        }

        .form-actions {
            display: flex;
            margin-top: 2rem;
        }

        .form-icon {
            position: relative;
        }

        .form-icon i {
            position: absolute;
            top: 50%;
            right: 1rem;
            transform: translateY(-50%);
            color: var(--gray);
        }

        @media (max-width: 768px) {
            body {
                flex-direction: column;
                padding: 1rem;
            }
            
            .sidebar {
                width: 100%;
                margin-right: 0;
                margin-bottom: 2rem;
            }
            
            .form-row {
                flex-direction: column;
                gap: 1rem;
            }
            
            .form-actions {
                flex-direction: column;
            }
            
            .btn {
                width: 100%;
                margin-bottom: 0.5rem;
            }
        }
    </style>
</head>
<body>
    <!-- Sidebar Navigation -->
    <aside class="sidebar">
        <div class="brand">
            <div class="brand-icon">
                <i class="fas fa-car-side"></i>
            </div>
            <div class="brand-name">EcoRide</div>
        </div>
        
      
        
        <ul class="nav-menu">
            <li class="nav-item">
                <a href="dashboard.jsp" class="nav-link">
                    <i class="fas fa-tachometer-alt nav-icon"></i>
                    <span class="nav-text">Tableau de bord</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="creer_trajet.jsp" class="nav-link">
                    <i class="fas fa-plus-circle nav-icon"></i>
                    <span class="nav-text">Créer un trajet</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="mes-trajets" class="nav-link active">
                    <i class="fas fa-car nav-icon"></i>
                    <span class="nav-text">Mes trajets</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="rechercher_trajet.jsp" class="nav-link">
                    <i class="fas fa-search nav-icon"></i>
                    <span class="nav-text">Rechercher</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="mes-reservations" class="nav-link">
                    <i class="fas fa-calendar-check nav-icon"></i>
                    <span class="nav-text">Réservations</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="messages-recus" class="nav-link">
                    <i class="fas fa-inbox nav-icon"></i>
                    <span class="nav-text">Messages</span>
                </a>
            </li>
           <li class="nav-item">
    <a href="chatbot.jsp" class="nav-link d-flex align-items-center px-3 py-2 rounded hover-effect">
        <i class="fas fa-robot nav-icon mr-3" style="color: #4e73df; font-size: 1.1rem;"></i>
        <span class="nav-text font-weight-bold" style="color: #2c3e50;">Chatbot Assistant</span>
        
    </a>
</li>
            
            <li class="nav-item">
                <a href="deconnexion.jsp" class="nav-link">
                    <i class="fas fa-sign-out-alt nav-icon"></i>
                    <span class="nav-text">Déconnexion</span>
                </a>
            </li>
        </ul>
    </aside>

    <!-- Main Content -->
    <div class="main-content">
        <div class="form-container">
            <div class="page-header">
                <i class="fas fa-edit"></i>
                <h2>Modifier le trajet</h2>
            </div>

            <form action="modifier-trajet" method="post">
                <input type="hidden" name="id" value="<%= id %>">

                <div class="form-group">
                    <label for="lieu_depart">Lieu de départ</label>
                    <div class="form-icon">
                        <input type="text" id="lieu_depart" name="lieu_depart" class="form-control" value="<%= depart %>" placeholder="Ex: Paris, 75015" required>
                        <i class="fas fa-map-marker-alt"></i>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="lieu_arrivee">Lieu d'arrivée</label>
                    <div class="form-icon">
                        <input type="text" id="lieu_arrivee" name="lieu_arrivee" class="form-control" value="<%= arrivee %>" placeholder="Ex: Lyon, 69002" required>
                        <i class="fas fa-map-marker-alt"></i>
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="date">Date</label>
                        <div class="form-icon">
                            <input type="date" id="date" name="date" class="form-control" value="<%= date %>" required>
                            <i class="fas fa-calendar-day"></i>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="heure">Heure</label>
                        <div class="form-icon">
                            <input type="time" id="heure" name="heure" class="form-control" value="<%= heure %>" required>
                            <i class="fas fa-clock"></i>
                        </div>
                    </div>
                </div>
                
                <div class="form-actions">
                    <a href="mes-trajets" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i> Annuler
                    </a>
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save"></i> Enregistrer
                    </button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>