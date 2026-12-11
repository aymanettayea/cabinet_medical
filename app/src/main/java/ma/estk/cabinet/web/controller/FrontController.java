package ma.estk.cabinet.web.controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.estk.cabinet.web.action.Command;
import ma.estk.cabinet.web.action.EnregistrerPatientCommand;
import ma.estk.cabinet.web.action.FormulairePatientCommand;
import ma.estk.cabinet.web.action.ListerPatientsCommand;
import ma.estk.cabinet.web.action.RechercherPatientCommand;
import ma.estk.cabinet.web.action.SupprimerPatientCommand;

@WebServlet("/controller")
public class FrontController extends HttpServlet {
    private final Map<String, Command> commands = new HashMap<>();

    @Override
    public void init() {
        commands.put("listerPatients", new ListerPatientsCommand());
        commands.put("rechercherPatient", new RechercherPatientCommand());
        commands.put("formulairePatient", new FormulairePatientCommand());
        commands.put("enregistrerPatient", new EnregistrerPatientCommand());
        commands.put("supprimerPatient", new SupprimerPatientCommand());
    }

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "listerPatients";
        Command c = commands.get(action);
        if (c == null) {
            resp.sendError(404, "Action inconnue: " + action);
            return;
        }
        try {
            String vue = c.execute(req, resp);
            if (vue != null) req.getRequestDispatcher(vue).forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
