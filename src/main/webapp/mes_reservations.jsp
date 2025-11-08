<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="web.MesReservationsServlet.ReservationInfo" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mes Réservations - Covoiturage</title>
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
            max-width: 800px;
        }

        .container {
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

        .reservation {
            background-color: white;
            border: 1px solid var(--gray-light);
            border-radius: 12px;
            margin-bottom: 1.5rem;
            padding: 1.5rem;
            transition: all 0.3s ease;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }

        .reservation:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .reservation-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1rem;
        }

        .reservation-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--primary);
        }

        .reservation-title i {
            margin-right: 0.5rem;
        }

        .reservation-date {
            font-size: 0.875rem;
            color: var(--gray);
            background: var(--gray-light);
            padding: 0.25rem 0.75rem;
            border-radius: 999px;
        }

        .reservation-details {
            margin-bottom: 1rem;
            padding-bottom: 1rem;
            border-bottom: 1px dashed var(--gray-light);
        }

        .detail-item {
            display: flex;
            align-items: center;
            margin-bottom: 0.5rem;
        }

        .detail-item i {
            width: 24px;
            color: var(--gray);
            margin-right: 0.5rem;
            text-align: center;
        }

        .actions {
            display: flex;
            gap: 0.75rem;
            flex-wrap: wrap;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            font-size: 0.875rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            border: none;
        }

        .btn i {
            margin-right: 0.5rem;
        }

        .btn-rate {
            background-color: var(--success);
            color: white;
        }

        .btn-rate:hover {
            background-color: #38a169;
            transform: translateY(-2px);
        }

        .btn-cancel {
            background-color: var(--danger);
            color: white;
        }

        .btn-cancel:hover {
            background-color: #e53e3e;
            transform: translateY(-2px);
        }

        .btn-contact {
            background-color: var(--primary);
            color: white;
        }

        .btn-contact:hover {
            background-color: var(--primary-dark);
            transform: translateY(-2px);
        }

        .empty-state {
            text-align: center;
            padding: 3rem;
            color: var(--gray);
        }

        .empty-state i {
            font-size: 3rem;
            margin-bottom: 1rem;
            color: var(--gray-light);
        }

        .empty-state p {
            font-size: 1.125rem;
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
            
            .actions {
                flex-direction: column;
                gap: 0.5rem;
            }
            
            .btn {
                width: 100%;
                justify-content: center;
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
                <a href="mes-trajets" class="nav-link">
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
                <a href="mes-reservations" class="nav-link active">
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
        <div class="container">
            <div class="page-header">
                <i class="fas fa-calendar-check"></i>
                <h2>Mes Réservations</h2>
            </div>

            <%
                List<ReservationInfo> reservations = (List<ReservationInfo>) request.getAttribute("reservations");

                if (reservations != null && !reservations.isEmpty()) {
                    for (ReservationInfo r : reservations) {
            %>
                <div class="reservation">
                    <div class="reservation-header">
                        <h3 class="reservation-title"><i class="fas fa-route"></i> <%= r.lieuDepart %> → <%= r.lieuArrivee %></h3>
                        <span class="reservation-date">Réservé le <%= r.dateReservation %></span>
                    </div>
                    
                    <div class="reservation-details">
                        <div class="detail-item">
                            <i class="fas fa-user"></i>
                            <span>Conducteur : <%= r.conducteurNom %></span>
                        </div>
                        <div class="detail-item">
                            <i class="fas fa-calendar-day"></i>
                            <span>Date du trajet : <%= r.date %> à <%= r.heure %></span>
                        </div>
                    </div>
                    
                    <div class="actions">
                        

                        <!-- Annuler la réservation -->
                        <form action="annuler-reservation" method="post" onsubmit="return confirm('Voulez-vous vraiment annuler cette réservation ?');">
                            <input type="hidden" name="trajet_id" value="<%= r.trajetId %>">
                            <button type="submit" class="btn btn-cancel">
                                <i class="fas fa-times"></i> Annuler
                            </button>
                        </form>

                        <!-- Contacter le conducteur -->
                        <a href="nouveau-message.jsp?destinataire_id=<%= r.conducteurId %>" class="btn btn-contact">
                            <i class="fas fa-envelope"></i> Contacter
                        </a>
                    </div>
                </div>
            <%
                    }
                } else {
            %>
                <div class="empty-state">
                    <i class="fas fa-calendar-times"></i>
                    <p>Aucune réservation trouvée</p>
                </div>
            <%
                }
            %>
        </div>
    </div>
</body>
</html>