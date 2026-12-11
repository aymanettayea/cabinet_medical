
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Page d'erreur</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f7fb;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }

        .error-box {
            background: white;
            padding: 40px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            max-width: 450px;
        }

        h1 { color: #dc3545; }
        p { color: #555; }

        a {
            display: inline-block;
            margin-top: 15px;
            padding: 12px 22px;
            background: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 6px;
        }
    </style>
</head>
<body>
    <div class="error-box">
        <h1>Une erreur est survenue !</h1>

        <p>
            ${messageErreur}
        </p>

        <a href="${pageContext.request.contextPath}/medecins">
            Retour à l'accueil
        </a>
    </div>
</body>
</html>
