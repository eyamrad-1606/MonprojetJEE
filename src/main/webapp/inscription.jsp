<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Inscription - Covoiturage</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 2rem;
        }

        .register-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            width: 100%;
            max-width: 480px;
            overflow: hidden;
        }

        .register-header {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: white;
            padding: 2rem;
            text-align: center;
            position: relative;
        }

        .brand-logo {
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 1rem;
        }

        .brand-logo i {
            font-size: 2rem;
            margin-right: 0.75rem;
        }

        .brand-name {
            font-size: 1.5rem;
            font-weight: 600;
        }

        .register-header h1 {
            font-size: 1.25rem;
            font-weight: 500;
            opacity: 0.9;
        }

        .register-form {
            padding: 2rem;
        }

        .form-title {
            color: var(--primary-dark);
            margin-bottom: 1.5rem;
            font-size: 1.5rem;
            text-align: center;
            font-weight: 600;
        }

        .form-group {
            margin-bottom: 1.5rem;
            position: relative;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: var(--dark);
        }

        .form-control {
            width: 100%;
            padding: 0.75rem 1rem 0.75rem 2.5rem;
            border: 1px solid var(--gray-light);
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background-color: var(--light);
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(90, 103, 216, 0.1);
            background-color: white;
        }

        .input-icon {
            position: absolute;
            left: 1rem;
            top: 2.5rem;
            color: var(--gray);
        }

        .btn {
            width: 100%;
            padding: 0.75rem;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            border: none;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(90, 103, 216, 0.3);
        }

        .btn i {
            margin-right: 0.5rem;
        }

        .form-footer {
            text-align: center;
            margin-top: 1.5rem;
            font-size: 0.875rem;
            color: var(--gray);
        }

        .form-footer a {
            color: var(--primary);
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
        }

        .form-footer a:hover {
            color: var(--primary-dark);
            text-decoration: underline;
        }

        .benefits {
            margin-top: 2rem;
            padding: 1.5rem;
            background-color: var(--gray-light);
            border-radius: 8px;
            border: 1px solid var(--gray-light);
        }

        .benefits h3 {
            color: var(--primary);
            margin-bottom: 1rem;
            font-size: 1rem;
            text-align: center;
            font-weight: 600;
        }

        .benefits ul {
            list-style: none;
            color: var(--dark);
        }

        .benefits li {
            margin-bottom: 0.75rem;
            padding-left: 1.75rem;
            position: relative;
            line-height: 1.5;
            font-size: 0.875rem;
        }

        .benefits li:before {
            content: "\f00c";
            font-family: "Font Awesome 6 Free";
            font-weight: 900;
            color: var(--success);
            position: absolute;
            left: 0;
        }

        .error-message {
            color: var(--danger);
            background-color: rgba(245, 101, 101, 0.1);
            padding: 0.75rem;
            border-radius: 8px;
            margin-bottom: 1.5rem;
            font-size: 0.875rem;
            text-align: center;
            display: none;
        }

        .error-message.show {
            display: block;
        }

        @media (max-width: 480px) {
            body {
                padding: 1rem;
                background-color: white;
            }
            
            .register-container {
                border-radius: 0;
                box-shadow: none;
            }
            
            .register-header {
                border-radius: 0;
            }
        }
    </style>
</head>
<body>
    <div class="register-container">
        <div class="register-header">
            <div class="brand-logo">
                <i class="fas fa-car-side"></i>
                <span class="brand-name">EcoRide</span>
            </div>
            <h1>Rejoignez notre communauté</h1>
        </div>
        
        <div class="register-form">
            <h2 class="form-title">Créer un compte</h2>
            
            <% if (request.getParameter("error") != null) { %>
                <div class="error-message show">
                    <i class="fas fa-exclamation-circle"></i> <%= request.getParameter("error") %>
                </div>
            <% } %>
            
            <form action="inscription" method="post">
                <div class="form-group">
                    <label for="nom">Nom complet</label>
                    <i class="fas fa-user input-icon"></i>
                    <input type="text" id="nom" name="nom" class="form-control" placeholder="Votre nom et prénom" required>
                </div>
                
                <div class="form-group">
                    <label for="email">Adresse email</label>
                    <i class="fas fa-envelope input-icon"></i>
                    <input type="email" id="email" name="email" class="form-control" placeholder="exemple@email.com" required>
                </div>
                
                <div class="form-group">
                    <label for="mot_de_passe">Mot de passe</label>
                    <i class="fas fa-lock input-icon"></i>
                    <input type="password" id="mot_de_passe" name="mot_de_passe" class="form-control" placeholder="Minimum 8 caractères" required minlength="8">
                </div>
                
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-user-plus"></i> S'inscrire maintenant
                </button>
                
                <div class="form-footer">
                    <p>Déjà membre? <a href="connexion.jsp">Connectez-vous ici</a></p>
                </div>
                
                <div class="benefits">
                    <h3>Avantages du covoiturage</h3>
                    <ul>
                        <li>Économisez jusqu'à 70% sur vos trajets</li>
                        <li>Solution écologique pour vos déplacements</li>
                        <li>Rencontrez des personnes de votre région</li>
                        <li>Système de notation pour plus de sécurité</li>
                    </ul>
                </div>
            </form>
        </div>
    </div>

    <script>
        // Animation pour les messages d'erreur
        document.addEventListener('DOMContentLoaded', function() {
            const errorMessage = document.querySelector('.error-message');
            if (errorMessage) {
                setTimeout(() => {
                    errorMessage.classList.add('show');
                }, 100);
            }
        });
    </script>
</body>
</html>