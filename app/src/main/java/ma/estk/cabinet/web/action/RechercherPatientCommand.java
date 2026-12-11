package ma.estk.cabinet.web.action;


import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.estk.cabinet.dao.impl.PatientDAOImpl;

public class RechercherPatientCommand implements Command {
    public String execute(HttpServletRequest req, HttpServletResponse resp) {
        String q = req.getParameter("q");
        if (q == null) q = "";
        req.setAttribute("q", q);
        req.setAttribute("patients", new PatientDAOImpl().rechercher(q.trim()));
        return "/patients/liste.jsp";
    }
}
