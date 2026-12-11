<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil - Cabinet Médical</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f7fb;
            color: #263445;
        }

        nav {
            background: #176b87;
            color: white;
            padding: 18px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        nav h2 {
            font-size: 23px;
        }

        nav a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
            font-weight: bold;
        }

        nav a:hover {
            text-decoration: underline;
        }

        .hero {
            background: linear-gradient(135deg, #176b87, #64b6c8);
            color: white;
            text-align: center;
            padding: 75px 20px;
        }

        .hero h1 {
            font-size: 36px;
            margin-bottom: 18px;
        }

        .hero p {
            font-size: 18px;
            line-height: 1.7;
        }

        .container {
            width: 85%;
            max-width: 1100px;
            margin: 45px auto;
        }

        .container h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #176b87;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 25px;
        }

        .card {
            background: white;
            padding: 30px 22px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 4px 15px rgba(0,0,0,0.07);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .card h3 {
            color: #176b87;
            margin-bottom: 15px;
        }

        .card p {
            color: #667085;
            line-height: 1.6;
            margin-bottom: 22px;
        }

        .btn {
            display: inline-block;
            background: #176b87;
            color: white;
            text-decoration: none;
            padding: 11px 22px;
            border-radius: 7px;
            font-weight: bold;
        }

        .btn:hover {
            background: #10546c;
        }

        footer {
            background: #176b87;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 60px;
        }

        @media (max-width: 600px) {
            nav {
                flex-direction: column;
                text-align: center;
            }

            nav a {
                margin: 8px;
                display: inline-block;
            }

            .hero h1 {
                font-size: 28px;
            }
        }
    </style>
</head>

<body>

    <nav>
        <h2>Cabinet Médical</h2>

        <div>
            <a href="${pageContext.request.contextPath}/accueil">Accueil</a>
            <a href="${pageContext.request.contextPath}/controller">Patients</a>
            <a href="${pageContext.request.contextPath}/rendez-vous">Rendez-vous</a>
        </div>
    </nav>

    <section class="hero">
        <h1>Bienvenue au Cabinet Médical</h1>
        <p>
            Bienvenue dans notre système de gestion médicale.<br>
            Gérez facilement les patients et les rendez-vous.
        </p>
    </section>

    <main class="container">
        <h2>Nos Services</h2>

        <div class="cards">

            <div class="card">
                <h3>Gestion des médecins</h3>
                <p>
                    Gérer les informations et les dossiers des médecins
                    du cabinet médical.
                </p>
                <a href="#" class="btn">Accéder</a>
            </div>

            <div class="card">
                <h3>Gestion des patients</h3>
                <p>
                    Ajouter, consulter, modifier et supprimer
                    les informations des patients.
                </p>
                <a href="${pageContext.request.contextPath}/controller"
                   class="btn">Accéder</a>
            </div>

            <div class="card">
                <h3>Gestion des rendez-vous</h3>
                <p>
                    Organiser et gérer les rendez-vous
                    entre les patients et les médecins.
                </p>
                <a href="${pageContext.request.contextPath}/rendez-vous"
                   class="btn">Accéder</a>
            </div>

        </div>
    </main>

    <footer>
        <p>&copy; 2026 Cabinet Médical - Tous droits réservés.</p>
    </footer>

</body>
</html>