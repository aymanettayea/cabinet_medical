<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Gestion des patients</title>
<style>
  body { font-family: Arial, sans-serif; margin: 30px; }
  table { border-collapse: collapse; width: 100%; margin-top: 15px; }
  th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
  th { background: #2c7be5; color: #fff; }
  a.btn, button { padding: 6px 12px; background: #2c7be5; color: #fff;
                  text-decoration: none; border: none; border-radius: 4px; cursor: pointer; }
  a.danger { background: #d9534f; }
</style>
</head>
<body>
  <h2>Gestion des patients</h2>

  <form action="${pageContext.request.contextPath}/controller" method="get">
    <input type="hidden" name="action" value="rechercherPatient">
    <input type="text" name="q" value="${q}" placeholder="Nom, prénom, téléphone ou email">
    <button type="submit">Rechercher</button>
    <a class="btn" href="${pageContext.request.contextPath}/controller?action=listerPatients">Tous</a>
    <a class="btn" href="${pageContext.request.contextPath}/controller?action=formulairePatient">+ Ajouter un patient</a>
  </form>

  <table>
    <tr>
      <th>ID</th><th>Nom</th><th>Prénom</th><th>Téléphone</th>
      <th>Email</th><th>Naissance</th><th>Actions</th>
    </tr>
    <c:forEach items="${patients}" var="p">
      <tr>
        <td>${p.id}</td>
        <td>${p.nom}</td>
        <td>${p.prenom}</td>
        <td>${p.telephone}</td>
        <td>${p.email}</td>
        <td>${p.dateNaissance}</td>
        <td>
          <a class="btn" href="${pageContext.request.contextPath}/controller?action=formulairePatient&id=${p.id}">Modifier</a>
          <a class="btn danger"
             href="${pageContext.request.contextPath}/controller?action=supprimerPatient&id=${p.id}"
             onclick="return confirm('Supprimer ce patient ?');">Supprimer</a>
        </td>
      </tr>
    </c:forEach>
    <c:if test="${empty patients}">
      <tr><td colspan="7">Aucun patient.</td></tr>
    </c:if>
  </table>
</body>
</html>