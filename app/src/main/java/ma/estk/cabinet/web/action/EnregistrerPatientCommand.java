package ma.estk.cabinet.web.action;

import java.sql.Date;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.estk.cabinet.dao.PatientDAO;
import ma.estk.cabinet.dao.impl.PatientDAOImpl;
import ma.estk.cabinet.model.Patient;

public class EnregistrerPatientCommand implements Command {
    public String execute(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        req.setCharacterEncoding("UTF-8");
        Patient p = new Patient();
        String id = req.getParameter("id");
        if (id != null && !id.isEmpty()) p.setId(Integer.parseInt(id));
        p.setNom(req.getParameter("nom"));
        p.setPrenom(req.getParameter("prenom"));
        p.setTelephone(req.getParameter("telephone"));
        p.setEmail(req.getParameter("email"));
        String dn = req.getParameter("dateNaissance");
        if (dn != null && !dn.isEmpty()) p.setDateNaissance(Date.valueOf(dn));

        PatientDAO dao = new PatientDAOImpl();
        if (p.getId() == 0) dao.ajouter(p); else dao.modifier(p);

        resp.sendRedirect(req.getContextPath() + "/controller?action=listerPatients");
        return null;
    }
}