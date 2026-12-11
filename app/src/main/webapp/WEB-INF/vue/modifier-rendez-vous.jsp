<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier rendez-vous</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 600px;
            width: calc(100% - 30px);
            margin: 40px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        h1 {
            text-align: center;
            color: #263b5e;
        }

        label {
            display: block;
            margin-top: 12px;
            color: #333;
            font-weight: bold;
        }

        input, select, button {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            background: #2563eb;
            color: white;
            border: none;
            cursor: pointer;
            font-weight: bold;
        }

        button:hover {
            background: #1d4ed8;
        }

        .back {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #2563eb;
            text-decoration: none;
        }

        .back:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="container">

    <h1>Modifier un rendez-vous</h1>

    <form action="${pageContext.request.contextPath}/rendez-vous"
          method="post">

        <input type="hidden" name="action" value="modifier">

        <input type="hidden" name="id" value="${rendezVous.id}">

        <label>Patient ID</label>
        <input type="number" name="patientId"
               value="${rendezVous.patientId}" required min="1">

        <label>Médecin ID</label>
        <input type="number" name="medecinId"
               value="${rendezVous.medecinId}" required min="1">

        <label>Date et heure</label>
        <input type="datetime-local" name="dateHeure"
               value="${rendezVous.dateHeure}" required>

        <label>Durée (minutes)</label>
        <input type="number" name="duree"
               value="${rendezVous.duree}" required min="1">

        <label>Statut</label>
        <select name="statut" required>

            <option value="EN_ATTENTE"
                ${rendezVous.statut == 'EN_ATTENTE' ? 'selected' : ''}>
                En attente
            </option>

            <option value="CONFIRME"
                ${rendezVous.statut == 'CONFIRME' ? 'selected' : ''}>
                Confirmé
            </option>

            <option value="ANNULE"
                ${rendezVous.statut == 'ANNULE' ? 'selected' : ''}>
                Annulé
            </option>

        </select>

        <button type="submit">
            Enregistrer les modifications
        </button>

    </form>

    <a class="back"
       href="${pageContext.request.contextPath}/rendez-vous">
        Retour à la liste
    </a>

</div>

</body>
</html>