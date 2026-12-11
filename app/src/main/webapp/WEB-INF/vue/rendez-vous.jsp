<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des rendez-vous</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 30px;
        }

        .container {
            max-width: 1100px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
        }

        h1 {
            color: #263b5e;
            text-align: center;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 12px;
            margin-bottom: 25px;
        }

        input, select, button {
            padding: 11px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            background: #2563eb;
            color: white;
            border: none;
            cursor: pointer;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
            text-align: center;
        }

        th {
            background: #263b5e;
            color: white;
        }

        .delete {
            background: #dc2626;
            color: white;
            padding: 7px 10px;
            text-decoration: none;
            border-radius: 5px;
        }

        .edit {
            background: #d97706;
            color: white;
            padding: 7px 10px;
            text-decoration: none;
            border-radius: 5px;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Gestion des rendez-vous</h1>

    <h2>Ajouter un rendez-vous</h2>

    <form action="${pageContext.request.contextPath}/rendez-vous"
          method="post">

        <input type="hidden" name="action" value="ajouter">

        <div class="form-grid">

            <input type="number" name="patientId"
                   placeholder="ID Patient" required min="1">

            <input type="number" name="medecinId"
                   placeholder="ID Médecin" required min="1">

            <input type="datetime-local" name="dateHeure" required>

            <input type="number" name="duree"
                   placeholder="Durée (minutes)" value="30"
                   required min="1">

            <select name="statut" required>
                <option value="EN_ATTENTE">En attente</option>
                <option value="CONFIRME">Confirmé</option>
                <option value="ANNULE">Annulé</option>
            </select>

            <button type="submit">Ajouter</button>

        </div>
    </form>

    <h2>Liste des rendez-vous</h2>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Patient</th>
                <th>Médecin</th>
                <th>Date et heure</th>
                <th>Durée</th>
                <th>Statut</th>
                <th>Actions</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach var="rv" items="${rendezVous}">
                <tr>
                    <td>${rv.id}</td>
                    <td>${rv.patientId}</td>
                    <td>${rv.medecinId}</td>
                    <td>${rv.dateHeure}</td>
                    <td>${rv.duree} min</td>
                    <td>${rv.statut}</td>
                    <td>
                        <a class="edit"
                           href="${pageContext.request.contextPath}/rendez-vous?action=modifier&id=${rv.id}">
                            Modifier
                        </a>

                        <a class="delete"
                           href="${pageContext.request.contextPath}/rendez-vous?action=supprimer&id=${rv.id}"
                           onclick="return confirm('Supprimer ce rendez-vous ?');">
                            Supprimer
                        </a>
                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty rendezVous}">
                <tr>
                    <td colspan="7">Aucun rendez-vous disponible.</td>
                </tr>
            </c:if>
        </tbody>
    </table>

</div>

</body>
</html>