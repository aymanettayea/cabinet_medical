package ma.estk.cabinet.web.action;


import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.estk.cabinet.dao.impl.PatientDAOImpl;

public class SupprimerPatientCommand implements Command {
    public String execute(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        new PatientDAOImpl().supprimer(Integer.parseInt(req.getParameter("id")));
        resp.sendRedirect(req.getContextPath() + "/controller?action=listerPatients");
        return null;
    }
    
}