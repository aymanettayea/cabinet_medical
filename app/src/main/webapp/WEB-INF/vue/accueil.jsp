<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil | Cabinet Médical</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f7fb;
            color: #243247;
        }

        .navbar {
            background: white;
            padding: 20px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 12px rgba(0,0,0,0.05);
        }

        .logo {
            color: #176b87;
            font-size: 23px;
            font-weight: bold;
        }

        .nav-links {
            display: flex;
            gap: 28px;
        }

        .nav-links a {
            text-decoration: none;
            color: #526174;
            font-size: 14px;
            font-weight: bold;
        }

        .nav-links a:hover {
            color: #176b87;
        }

        .container {
            width: 86%;
            max-width: 1200px;
            margin: 45px auto;
        }

        .hero {
            background: linear-gradient(120deg, #176b87, #2499ad);
            color: white;
            padding: 55px;
            border-radius: 18px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            min-height: 260px;
        }

        .hero h1 {
            font-size: 34px;
            margin-bottom: 15px;
        }

        .hero p {
            font-size: 16px;
            line-height: 1.7;
            max-width: 550px;
            opacity: 0.95;
        }

        .hero-icon {
            font-size: 85px;
            margin-right: 25px;
        }

        .section-title {
            margin: 40px 0 22px;
            font-size: 23px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 22px;
        }

        .card {
            background: white;
            padding: 28px;
            border-radius: 14px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.04);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 22px rgba(0,0,0,0.08);
        }

        .card-icon {
            font-size: 35px;
            margin-bottom: 18px;
        }

        .card h3 {
            margin-bottom: 12px;
            font-size: 19px;
        }

        .card p {
            color: #758195;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 22px;
        }

        .card a {
            display: inline-block;
            background: #176b87;
            color: white;
            text-decoration: none;
            padding: 11px 18px;
            border-radius: 7px;
            font-size: 13px;
            font-weight: bold;
        }

        .card a:hover {
            background: #12536b;
        }

        .footer {
            text-align: center;
            padding: 25px;
            color: #8995a5;
            font-size: 13px;
            margin-top: 55px;
        }

        @media(max-width: 750px) {
            .navbar {
                flex-direction: column;
                gap: 18px;
            }

            .nav-links {
                gap: 15px;
                flex-wrap: wrap;
                justify-content: center;
            }

            .container {
                width: 92%;
            }

            .hero {
                padding: 30px;
            }

            .hero h1 {
                font-size: 26px;
            }

            .hero-icon {
                display: none;
            }

            .cards {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

<nav class="navbar">
    <div class="logo">✚ Cabinet Médical</div>

    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/accueil">Accueil</a>
        <a href="${pageContext.request.contextPath}/rendez-vous">Rendez-vous</a>
    </div>
</nav>

<main class="container">

    <section class="hero">
        <div>
            <h1>Bienvenue au Cabinet Médical</h1>
            <p>
                Votre espace de gestion médicale.
                Gérez facilement les patients, les médecins
                et les rendez-vous depuis une seule plateforme.
            </p>
        </div>

        <div class="hero-icon">⚕</div>
    </section>

    <h2 class="section-title">Nos services</h2>

    <section class="cards">

        <div class="card">
            <div class="card-icon">👨‍⚕️</div>
            <h3>Gestion des médecins</h3>
            <p>
                Consultez et gérez les informations
                des médecins du cabinet.
            </p>
        </div>

        <div class="card">
            <div class="card-icon">👥</div>
            <h3>Gestion des patients</h3>
            <p>
                Organisez les informations et les dossiers
                des patients.
            </p>
        </div>

        <div class="card">
            <div class="card-icon">📅</div>
            <h3>Gestion des rendez-vous</h3>
            <p>
                Ajoutez, consultez et modifiez
                les rendez-vous médicaux.
            </p>

            <a href="${pageContext.request.contextPath}/rendez-vous">
                Accéder aux rendez-vous →
            </a>
        </div>

    </section>

</main>

<footer class="footer">
    © 2026 Cabinet Médical - Tous droits réservés.
</footer>

</body>
</html>