<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Patient</title>
<style>
  body { font-family: Arial, sans-serif; margin: 30px; }
  label { display: block; margin-top: 10px; }
  input { padding: 6px; width: 300px; }
  button { margin-top: 15px; padding: 8px 16px; background: #2c7be5; color: #fff; border: none; border-radius: 4px; }
</style>
</head>
<body>
  <h2><c:choose>
        <c:when test="${not empty patient}">Modifier le patient</c:when>
        <c:otherwise>Ajouter un patient</c:otherwise>
      </c:choose></h2>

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

    <br>
    <button type="submit">Enregistrer</button>
    <a href="${pageContext.request.contextPath}/controller?action=listerPatients">Annuler</a>
  </form>
</body>
</html>