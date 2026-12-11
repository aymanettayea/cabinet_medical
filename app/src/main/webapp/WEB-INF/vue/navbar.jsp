<nav class="navbar">
    <h2>Cabinet Médical</h2>

    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/accueil">Accueil</a>
        <a href="${pageContext.request.contextPath}/controller">Patients</a>
        <a href="${pageContext.request.contextPath}/rendez-vous">Rendez-vous</a>
        <a href="${pageContext.request.contextPath}/medecins">Médecins</a>
    </div>
</nav>

<style>
.navbar {
    background: #176b87;
    color: white;
    padding: 18px 8%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    position: sticky;
    top: 0;
    z-index: 1000;
}

.navbar a {
    color: white;
    text-decoration: none;
    margin-left: 20px;
    font-weight: bold;
}

.navbar a:hover {
    text-decoration: underline;
}
</style>