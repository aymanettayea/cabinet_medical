<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Patient</title>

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
        max-width: 600px;
        margin: 40px auto;
        padding: 30px;
        background: white;
        border-radius: 10px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.05);
    }

    h2 {
        color: white;
        text-align: center;
    }

    label {
        display: block;
        margin-top: 15px;
        margin-bottom: 7px;
        font-weight: bold;
        color: #333;
    }

    input {
        padding: 10px;
        width: 100%;
        border: 1px solid #ccd6e0;
        border-radius: 5px;
        font-size: 15px;
    }

    input:focus {
        outline: none;
        border-color: #176b87;
    }

    button {
        margin-top: 20px;
        padding: 10px 20px;
        background: #176b87;
        color: #fff;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 15px;
    }

    button:hover {
        background: #12566d;
    }

    .cancel-link {
        margin-left: 15px;
        color: #176b87;
        text-decoration: none;
    }

    .cancel-link:hover {
        text-decoration: underline;
    }
</style>
</head>

<body>

<%@ include file="../WEB-INF/vue/navbar.jsp" %>

<div class="container">

    <h2>
        <c:choose>
            <c:when test="${not empty patient}">
                Modifier le patient
            </c:when>
            <c:otherwise>
                Ajouter un patient
            </c:otherwise>
        </c:choose>
    </h2>

    <form action="${pageContext.request.contextPath}/controller" method="post">

        <input type="hidden" name="action" value="enregistrerPatient">
        <input type="hidden" name="id" value="${patient.id}">

        <label>Nom</label>
        <input type="text" name="nom" value="${patient.nom}" required>

        <label>Prénom</label>
        <input type="text" name="prenom" value="${patient.prenom}" required>

        <label>Téléphone</label>
        <input type="text" name="telephone" value="${patient.telephone}">

        <label>Email</label>
        <input type="email" name="email" value="${patient.email}">

        <label>Date de naissance</label>
        <input type="date" name="dateNaissance" value="${patient.dateNaissance}">

        <button type="submit">Enregistrer</button>

        <a class="cancel-link"
           href="${pageContext.request.contextPath}/controller?action=listerPatients">
            Annuler
        </a>

    </form>

</div>

</body>
</html>