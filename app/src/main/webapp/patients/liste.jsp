<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Gestion des patients</title>

<style>
    * {
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
        background: #f4f6f9;
    }

    .container {
        max-width: 1200px;
        margin: 30px auto;
        padding: 25px;
        background: white;
        border-radius: 10px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.05);
    }

    h2 {
        color: white;
        text-align: center;
    }

    .search-form {
        display: flex;
        flex-wrap: wrap;
        gap: 10px;
        align-items: center;
        margin-top: 25px;
    }

    .search-form input[type="text"] {
        flex: 1;
        min-width: 220px;
        padding: 10px;
        border: 1px solid #ccd6e0;
        border-radius: 5px;
    }

    table {
        border-collapse: collapse;
        width: 100%;
        margin-top: 25px;
        background: white;
    }

    th, td {
        border-bottom: 1px solid #ddd;
        padding: 12px;
        text-align: center;
    }

    th {
        background: #263b5e;
        color: white;
    }

    tr:hover {
        background: #f4f6f9;
    }

    a.btn, button {
        display: inline-block;
        padding: 8px 12px;
        background: #2563eb;
        color: white;
        text-decoration: none;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 14px;
    }

    a.btn:hover, button:hover {
        background: #1d4ed8;
    }

    a.danger {
        background: #d9534f;
    }

    a.danger:hover {
        background: #c9302c;
    }

    .empty {
        padding: 20px;
        color: #777;
    }
</style>
</head>

<body>

<%@ include file="../WEB-INF/vue/navbar.jsp" %>

<div class="container">

    <h2>Gestion des patients</h2>

    <form class="search-form"
          action="${pageContext.request.contextPath}/controller"
          method="get">

        <input type="hidden" name="action" value="rechercherPatient">

        <input type="text"
               name="q"
               value="${q}"
               placeholder="Nom, prénom, téléphone ou email">

        <button type="submit">Rechercher</button>

        <a class="btn"
           href="${pageContext.request.contextPath}/controller?action=listerPatients">
            Tous
        </a>

        <a class="btn"
           href="${pageContext.request.contextPath}/controller?action=formulairePatient">
            + Ajouter un patient
        </a>

    </form>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nom</th>
                <th>Prénom</th>
                <th>Téléphone</th>
                <th>Email</th>
                <th>Naissance</th>
                <th>Actions</th>
            </tr>
        </thead>

        <tbody>

            <c:forEach items="${patients}" var="p">
                <tr>
                    <td>${p.id}</td>
                    <td>${p.nom}</td>
                    <td>${p.prenom}</td>
                    <td>${p.telephone}</td>
                    <td>${p.email}</td>
                    <td>${p.dateNaissance}</td>

                    <td>
                        <a class="btn"
                           href="${pageContext.request.contextPath}/controller?action=formulairePatient&id=${p.id}">
                            Modifier
                        </a>

                        <a class="btn danger"
                           href="${pageContext.request.contextPath}/controller?action=supprimerPatient&id=${p.id}"
                           onclick="return confirm('Supprimer ce patient ?');">
                            Supprimer
                        </a>
                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty patients}">
                <tr>
                    <td colspan="7" class="empty">
                        Aucun patient.
                    </td>
                </tr>
            </c:if>

        </tbody>
    </table>

</div>

</body>
</html>