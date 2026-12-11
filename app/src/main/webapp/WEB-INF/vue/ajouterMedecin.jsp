
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter un médecin</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #eef4f9;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 25px;
        }

        .container {
            background: white;
            width: 100%;
            max-width: 550px;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
        }

        h1 {
            text-align: center;
            color: #1769aa;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #777;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccd6e0;
            border-radius: 7px;
            font-size: 15px;
            outline: none;
            transition: 0.3s;
        }

        input:focus {
            border-color: #1769aa;
            box-shadow: 0 0 5px rgba(23, 105, 170, 0.2);
        }

        button {
            width: 100%;
            padding: 14px;
            background: #1769aa;
            color: white;
            border: none;
            border-radius: 7px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #104e80;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #1769aa;
            text-decoration: none;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

    <div class="container">

        <h1>Ajouter un médecin</h1>
        <p class="subtitle">Veuillez remplir les informations du médecin</p>

        <form action="${pageContext.request.contextPath}/medecins"
              method="post">

            <div class="form-group">
                <label>Nom :</label>
                <input type="text" name="nom" required>
            </div>

            <div class="form-group">
                <label>Prénom :</label>
                <input type="text" name="prenom" required>
            </div>

            <div class="form-group">
                <label>Spécialité :</label>
                <input type="text" name="specialite" required>
            </div>

            <div class="form-group">
                <label>Téléphone :</label>
                <input type="text" name="telephone">
            </div>

            <div class="form-group">
                <label>Email :</label>
                <input type="email" name="email">
            </div>

            <button type="submit">Ajouter le médecin</button>

        </form>

        <a class="back-link"
           href="${pageContext.request.contextPath}/medecins">
            Retour à la liste des médecins
        </a>

    </div>

</body>
</html>
