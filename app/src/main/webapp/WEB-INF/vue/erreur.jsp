<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Erreur</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            padding: 50px;
        }

        .container {
            max-width: 600px;
            margin: auto;
            padding: 30px;
            background: white;
            border-radius: 10px;
            text-align: center;
        }

        h1 {
            color: #dc2626;
        }

        .message {
            background: #fee2e2;
            padding: 15px;
            border-radius: 5px;
            color: #991b1b;
        }

        a {
            display: inline-block;
            margin-top: 20px;
            color: #2563eb;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Une erreur est survenue</h1>

    <p class="message">
        ${erreur}
    </p>

    <a href="${pageContext.request.contextPath}/rendez-vous">
        Retour à la gestion des rendez-vous
    </a>

</div>

</body>
</html>