<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.estk.cabinet.model.Medecin" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des médecins</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 1100px;
            margin: 30px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        h1 {
            color: #263b5e;
            text-align: center;
        }

        h2 {
            color: white;
        }

        .add-button {
            display: inline-block;
            background: #2563eb;
            color: white;
            padding: 11px 16px;
            border-radius: 5px;
            text-decoration: none;
            margin-bottom: 15px;
        }

        .add-button:hover {
            background: #1d4ed8;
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

        tr:hover {
            background: #f4f6f9;
        }

        .empty {
            color: #777;
            padding: 20px;
        }
    </style>
</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="container">

    <h1>Gestion des médecins</h1>

    <h2>Liste des médecins</h2>

    <a class="add-button"
       href="${pageContext.request.contextPath}/medecins?action=ajouter">
        + Ajouter un médecin
    </a>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nom</th>
                <th>Prénom</th>
                <th>Spécialité</th>
                <th>Téléphone</th>
                <th>Email</th>
            </tr>
        </thead>

        <tbody>
        <%
            List<Medecin> medecins =
                (List<Medecin>) request.getAttribute("medecins");

            if (medecins != null && !medecins.isEmpty()) {
                for (Medecin m : medecins) {
        %>
            <tr>
                <td><%= m.getId() %></td>
                <td><%= m.getNom() %></td>
                <td><%= m.getPrenom() %></td>
                <td><%= m.getSpecialite() %></td>
                <td><%= m.getTelephone() %></td>
                <td><%= m.getEmail() %></td>
            </tr>
        <%
                }
            } else {
        %>
            <tr>
                <td colspan="6" class="empty">
                    Aucun médecin disponible.
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>

</div>

</body>
</html>