<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EcoRide - Covoiturage Écologique</title>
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
            color: var(--dark);
            line-height: 1.6;
            background-color: var(--light);
        }

        /* Header */
        .header {
            background: white;
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .logo {
            display: flex;
            align-items: center;
            text-decoration: none;
            color: var(--primary-dark);
        }

        .logo i {
            font-size: 2rem;
            margin-right: 0.75rem;
        }

        .logo-text {
            font-size: 1.5rem;
            font-weight: 600;
        }

        .nav-links {
            display: flex;
            gap: 2rem;
        }

        .nav-links a {
            color: var(--dark);
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
        }

        .nav-links a:hover {
            color: var(--primary);
        }

        .btn {
            padding: 0.5rem 1.5rem;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: white;
            border: none;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(90, 103, 216, 0.3);
        }

        .btn i {
            margin-right: 0.5rem;
        }

        /* Hero Section */
        .hero {
            background: linear-gradient(rgba(255,255,255,0.9), rgba(255,255,255,0.9)), 
                        url('https://images.unsplash.com/photo-1502877338535-766e1452684a?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80') no-repeat center center;
            background-size: cover;
            padding: 6rem 2rem;
            text-align: center;
            color: var(--dark);
        }

        .hero h1 {
            font-size: 3rem;
            margin-bottom: 1.5rem;
            line-height: 1.2;
        }

        .hero p {
            font-size: 1.25rem;
            max-width: 700px;
            margin: 0 auto 3rem;
            color: var(--gray);
        }

        .hero-buttons {
            display: flex;
            justify-content: center;
            gap: 1.5rem;
            margin-top: 2rem;
        }

        /* Stats Section */
        .stats {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: white;
            padding: 4rem 2rem;
            text-align: center;
        }

        .stats-container {
            display: flex;
            justify-content: space-around;
            max-width: 1200px;
            margin: 0 auto;
            flex-wrap: wrap;
            gap: 2rem;
        }

        .stat-item {
            flex: 1;
            min-width: 200px;
        }

        .stat-number {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .stat-label {
            font-size: 1.1rem;
            opacity: 0.9;
        }

        /* Features Section */
        .features {
            padding: 6rem 2rem;
            text-align: center;
            background-color: white;
        }

        .section-title {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            color: var(--primary-dark);
        }

        .section-subtitle {
            font-size: 1.25rem;
            color: var(--gray);
            max-width: 700px;
            margin: 0 auto 4rem;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 3rem;
            max-width: 1200px;
            margin: 0 auto;
        }

        .feature-card {
            background: var(--light);
            border-radius: 16px;
            padding: 2.5rem 2rem;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: transform 0.3s ease;
        }

        .feature-card:hover {
            transform: translateY(-10px);
        }

        .feature-icon {
            font-size: 3rem;
            color: var(--primary);
            margin-bottom: 1.5rem;
        }

        .feature-title {
            font-size: 1.5rem;
            margin-bottom: 1rem;
            color: var(--dark);
        }

        .feature-desc {
            color: var(--gray);
            line-height: 1.7;
        }

        /* Testimonials */
        .testimonials {
            padding: 6rem 2rem;
            background-color: var(--gray-light);
            text-align: center;
        }

        .testimonial-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
            max-width: 1200px;
            margin: 4rem auto 0;
        }

        .testimonial-card {
            background: white;
            border-radius: 16px;
            padding: 2rem;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            text-align: left;
        }

        .testimonial-text {
            font-style: italic;
            margin-bottom: 1.5rem;
            color: var(--dark);
        }

        .testimonial-author {
            display: flex;
            align-items: center;
        }

        .author-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background-color: var(--gray-light);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 1rem;
            color: var(--primary);
            font-weight: 600;
        }

        .author-info h4 {
            color: var(--dark);
        }

        .author-info p {
            color: var(--gray);
            font-size: 0.9rem;
        }

        /* CTA Section */
        .cta {
            padding: 6rem 2rem;
            text-align: center;
            background: linear-gradient(rgba(90, 103, 216, 0.9), rgba(90, 103, 216, 0.9)), 
                        url('https://images.unsplash.com/photo-1531545514256-b1400bc00f31?ixlib=rb-4.0.3&auto=format&fit=crop&w=1974&q=80') no-repeat center center;
            background-size: cover;
            color: white;
        }

        .cta h2 {
            font-size: 2.5rem;
            margin-bottom: 1.5rem;
        }

        .cta p {
            font-size: 1.25rem;
            max-width: 700px;
            margin: 0 auto 3rem;
            opacity: 0.9;
        }

        /* Footer */
        .footer {
            background-color: var(--dark);
            color: white;
            padding: 4rem 2rem 2rem;
        }

        .footer-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 3rem;
            max-width: 1200px;
            margin: 0 auto;
        }

        .footer-col h3 {
            font-size: 1.25rem;
            margin-bottom: 1.5rem;
            position: relative;
            padding-bottom: 0.75rem;
        }

        .footer-col h3:after {
            content: '';
            position: absolute;
            left: 0;
            bottom: 0;
            width: 40px;
            height: 2px;
            background-color: var(--primary);
        }

        .footer-links {
            list-style: none;
        }

        .footer-links li {
            margin-bottom: 0.75rem;
        }

        .footer-links a {
            color: var(--gray-light);
            text-decoration: none;
            transition: color 0.3s;
        }

        .footer-links a:hover {
            color: white;
        }

        .social-links {
            display: flex;
            gap: 1rem;
            margin-top: 1.5rem;
        }

        .social-link {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: rgba(255,255,255,0.1);
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s;
        }

        .social-link:hover {
            background-color: var(--primary);
            transform: translateY(-3px);
        }

        .copyright {
            text-align: center;
            margin-top: 4rem;
            padding-top: 2rem;
            border-top: 1px solid rgba(255,255,255,0.1);
            color: var(--gray-light);
            font-size: 0.9rem;
        }

        @media (max-width: 768px) {
            .hero h1 {
                font-size: 2.5rem;
            }
            
            .hero-buttons {
                flex-direction: column;
                align-items: center;
            }
            
            .nav-links {
                display: none;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header class="header">
        <a href="#" class="logo">
            <i class="fas fa-car-side"></i>
            <span class="logo-text">EcoRide</span>
        </a>
        
        <a href="connexion.jsp" class="btn btn-primary">
            <i class="fas fa-sign-in-alt"></i> Connexion
        </a>
    </header>

    <!-- Hero Section -->
    <section class="hero">
        <h1>Partagez la route,<br>préservez la planète</h1>
        <p>Rejoignez la communauté de covoiturage la plus écologique et économique de votre région</p>
        <div class="hero-buttons">
            <a href="inscription.jsp" class="btn btn-primary">
                <i class="fas fa-user-plus"></i> S'inscrire gratuitement
            </a>
            <a href="connexion.jsp" class="btn" style="background: white; color: var(--primary); border: 1px solid var(--primary-light);">
                <i class="fas fa-search"></i> Connexion
            </a>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="stats">
        <div class="stats-container">
            <div class="stat-item">
                <div class="stat-number">10K+</div>
                <div class="stat-label">Membres actifs</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">50K+</div>
                <div class="stat-label">Trajets partagés</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">500+</div>
                <div class="stat-label">Villes couvertes</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">120T</div>
                <div class="stat-label">CO₂ économisé</div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features">
        <h2 class="section-title">Pourquoi choisir EcoRide ?</h2>
        <p class="section-subtitle">Découvrez les avantages de notre plateforme de covoiturage écologique</p>
        
        <div class="features-grid">
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-leaf"></i>
                </div>
                <h3 class="feature-title">Écologique</h3>
                <p class="feature-desc">Réduisez votre empreinte carbone en partageant vos trajets. Chaque voyage partagé compte pour la planète.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-piggy-bank"></i>
                </div>
                <h3 class="feature-title">Économique</h3>
                <p class="feature-desc">Partagez les frais de route et économisez jusqu'à 75% sur vos trajets réguliers.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-shield-alt"></i>
                </div>
                <h3 class="feature-title">Sécurisé</h3>
                <p class="feature-desc">Notre système de notation et de vérification garantit des trajets en toute confiance.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-smile"></i>
                </div>
                <h3 class="feature-title">Convivial</h3>
                <p class="feature-desc">Rencontrez des personnes partageant les mêmes valeurs écologiques que vous.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-bolt"></i>
                </div>
                <h3 class="feature-title">Rapide</h3>
                <p class="feature-desc">Trouvez ou proposez un trajet en quelques clics seulement.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-star"></i>
                </div>
                <h3 class="feature-title">Fiable</h3>
                <p class="feature-desc">Notre communauté est composée de conducteurs et passagers vérifiés.</p>
            </div>
        </div>
    </section>

    <!-- Testimonials Section -->
    <section class="testimonials">
        <h2 class="section-title">Ce que disent nos membres</h2>
        <p class="section-subtitle">Découvrez les expériences de nos utilisateurs satisfaits</p>
        
        <div class="testimonial-grid">
            <div class="testimonial-card">
                <p class="testimonial-text">"EcoRide a complètement changé ma façon de me déplacer. Non seulement j'économise de l'argent, mais je rencontre aussi des personnes intéressantes tout en réduisant mon impact écologique."</p>
                <div class="testimonial-author">
                    <div class="author-avatar">H</div>
                    <div class="author-info">
                        <h4>Houda Jouba</h4>
                       
                    </div>
                </div>
            </div>
            <div class="testimonial-card">
                <p class="testimonial-text">"En tant que conducteur régulier, EcoRide me permet de rentabiliser mes trajets domicile-travail. La plateforme est intuitive et la communauté est très sympathique."</p>
                <div class="testimonial-author">
                    <div class="author-avatar">F</div>
                    <div class="author-info">
                        <h4>Farah Nafti</h4>
                        
                    </div>
                </div>
            </div>
            <div class="testimonial-card">
                <p class="testimonial-text">"Je fais confiance à EcoRide pour mes déplacements entre villes. Le système de notation est rassurant et j'ai toujours trouvé des trajets correspondant à mes besoins."</p>
                <div class="testimonial-author">
                    <div class="author-avatar">A</div>
                    <div class="author-info">
                        <h4>Ala Mrad</h4>
                        
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="cta">
        <h2>Prêt à rejoindre l'aventure EcoRide ?</h2>
        <p>Inscrivez-vous gratuitement et commencez à économiser tout en protégeant l'environnement dès aujourd'hui.</p>
        <a href="inscription.jsp" class="btn btn-primary" style="padding: 1rem 2rem; font-size: 1.1rem;">
            <i class="fas fa-user-plus"></i> Créer un compte
        </a>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-container">
            <div class="footer-col">
                <h3>EcoRide</h3>
                <p>La solution de covoiturage écologique et économique pour tous vos déplacements.</p>
                <div class="social-links">
                    <a href="#" class="social-link"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="social-link"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="social-link"><i class="fab fa-instagram"></i></a>
                    <a href="#" class="social-link"><i class="fab fa-linkedin-in"></i></a>
                </div>
            </div>
            <div class="footer-col">
                <h3>Navigation</h3>
                <ul class="footer-links">
                    <li><a href="#">Accueil</a></li>
                    <li><a href="#">Comment ça marche</a></li>
                    <li><a href="#">Avantages</a></li>
                    <li><a href="#">Témoignages</a></li>
                    <li><a href="#">Tarifs</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h3>Légal</h3>
                <ul class="footer-links">
                    <li><a href="#">Conditions d'utilisation</a></li>
                    <li><a href="#">Politique de confidentialité</a></li>
                    <li><a href="#">Cookies</a></li>
                    <li><a href="#">Mentions légales</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h3>Contact</h3>
                <ul class="footer-links">
                    <li><a href="mailto:contact@ecoride.com">contact@ecoride.com</a></li>
                    <li><a href="tel:+33123456789">01 23 45 67 89</a></li>
                    <li><a href="#">Support</a></li>
                    <li><a href="#">FAQ</a></li>
                </ul>
            </div>
        </div>
        <div class="copyright">
            &copy; 2025 EcoRide. Tous droits réservés.
        </div>
    </footer>
</body>
</html>