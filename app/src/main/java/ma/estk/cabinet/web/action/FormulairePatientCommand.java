package ma.estk.cabinet.web.action;


import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.estk.cabinet.dao.impl.PatientDAOImpl;

public class FormulairePatientCommand implements Command {
    public String execute(HttpServletRequest req, HttpServletResponse resp) {
        String id = req.getParameter("id");
        if (id != null && !id.isEmpty()) {
            req.setAttribute("patient",
                new PatientDAOImpl().trouverParId(Integer.parseInt(id)));
        }
        return "/patients/formulaire.jsp";
    }
}