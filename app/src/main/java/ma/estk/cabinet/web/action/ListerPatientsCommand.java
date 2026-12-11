package ma.estk.cabinet.web.action;


import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.estk.cabinet.dao.impl.PatientDAOImpl;

public class ListerPatientsCommand implements Command {
    public String execute(HttpServletRequest req, HttpServletResponse resp) {
        req.setAttribute("patients", new PatientDAOImpl().lister());
        return "/patients/liste.jsp";
    }
}
