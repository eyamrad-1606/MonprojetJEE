<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%
    String nom = (String) session.getAttribute("nom");
    Integer userId = (Integer) session.getAttribute("userId");

    if (nom == null || userId == null) {
        response.sendRedirect("connexion.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Tableau de bord - Covoiturage</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #4361ee;
            --primary-hover: #3a56d4;
            --secondary: #3f37c9;
            --success: #4cc9f0;
            --danger: #f72585;
            --light: #f8f9fa;
            --dark: #212529;
            --gray: #6c757d;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
            min-height: 100vh;
            padding: 2rem;
            color: var(--dark);
        }
        
        .dashboard-container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            overflow: hidden;
        }
        
        .dashboard-header {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            color: white;
            padding: 2rem;
            text-align: center;
            position: relative;
        }
        
        .user-greeting {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1rem;
            margin-bottom: 0.5rem;
        }
        
        .user-greeting h1 {
            font-size: 1.8rem;
            font-weight: 600;
        }
        
        .user-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background-color: rgba(255, 255, 255, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
        }
        
        .welcome-text {
            font-size: 1rem;
            opacity: 0.9;
            margin-bottom: 1rem;
        }
        
        .dashboard-menu {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            padding: 2rem;
        }
        
        .menu-card {
            background: white;
            border-radius: 12px;
            padding: 1.5rem;
            text-align: center;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            border: 1px solid rgba(0, 0, 0, 0.05);
            cursor: pointer;
        }
        
        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            border-color: var(--primary);
        }
        
        .menu-icon {
            font-size: 2rem;
            margin-bottom: 1rem;
            color: var(--primary);
        }
        
        .menu-title {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
            color: var(--dark);
        }
        
        .menu-description {
            font-size: 0.85rem;
            color: var(--gray);
            margin-bottom: 1rem;
        }
        
        .menu-link {
            text-decoration: none;
            color: inherit;
        }
        
        .logout-btn {
            display: block;
            width: 100%;
            padding: 1rem;
            background: var(--danger);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s;
            text-align: center;
            margin-top: 1rem;
        }
        
        .logout-btn:hover {
            background: #d11a6b;
        }
        
        @media (max-width: 600px) {
            .dashboard-menu {
                grid-template-columns: 1fr;
            }
            
            body {
                padding: 1rem;
            }
        }
    </style>
</head>
<body>
    <div class="dashboard-container">
        <div class="dashboard-header">
            <div class="user-greeting">
                <div class="user-avatar">
                    <i class="fas fa-user"></i>
                </div>
                <h1>Bonjour, <%= nom %></h1>
            </div>
            <p class="welcome-text">Gérez vos trajets et vos réservations en toute simplicité</p>
        </div>
        
        <div class="dashboard-menu">
            <a href="creer_trajet.jsp" class="menu-link">
                <div class="menu-card">
                    <div class="menu-icon">
                        <i class="fas fa-plus-circle"></i>
                    </div>
                    <h3 class="menu-title">Créer un trajet</h3>
                    <p class="menu-description">Proposez un nouveau trajet aux autres membres</p>
                </div>
            </a>
            
            <a href="mes-trajets" class="menu-link">
                <div class="menu-card">
                    <div class="menu-icon">
                        <i class="fas fa-car"></i>
                    </div>
                    <h3 class="menu-title">Mes trajets</h3>
                    <p class="menu-description">Consultez et gérez vos trajets proposés</p>
                </div>
            </a>
            
            <a href="rechercher_trajet.jsp" class="menu-link">
                <div class="menu-card">
                    <div class="menu-icon">
                        <i class="fas fa-search"></i>
                    </div>
                    <h3 class="menu-title">Rechercher</h3>
                    <p class="menu-description">Trouvez des trajets correspondant à vos besoins</p>
                </div>
            </a>
            
            <a href="mes-reservations" class="menu-link">
                <div class="menu-card">
                    <div class="menu-icon">
                        <i class="fas fa-calendar-check"></i>
                    </div>
                    <h3 class="menu-title">Réservations</h3>
                    <p class="menu-description">Vos trajets réservés et passagers</p>
                </div>
            </a>
            
            <a href="messages-recus" class="menu-link">
                <div class="menu-card">
                    <div class="menu-icon">
                        <i class="fas fa-inbox"></i>
                    </div>
                    <h3 class="menu-title">Messages</h3>
                    <p class="menu-description">Communiquez avec les autres membres</p>
                </div>
            </a>
             <a href="chatbot.jsp" class="menu-link">
                <div class="menu-card">
                    <div class="menu-icon">
                        <i class="fas fa-inbox"></i>
                    </div>
                    <h3 class="menu-title">Chatbot</h3>
                    <p class="menu-description">Communiquez avec l'assistant d'ecoRide</p>
                </div>
            </a>
            
            
        </div>
        
        <div style="padding: 0 2rem 2rem 2rem;">
            <a href="deconnexion.jsp" class="logout-btn">
                <i class="fas fa-sign-out-alt"></i> Se déconnecter
            </a>
        </div>
    </div>
</body>
</html>