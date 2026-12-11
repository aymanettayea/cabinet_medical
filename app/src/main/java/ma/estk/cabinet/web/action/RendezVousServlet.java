package ma.estk.cabinet.web.action;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import ma.estk.cabinet.model.RendezVous;
import ma.estk.cabinet.service.RendezVousService;

@WebServlet("/rendez-vous")
public class RendezVousServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private RendezVousService service;

    @Override
    public void init() throws ServletException {
        service = new RendezVousService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            if ("supprimer".equals(action)) {
                supprimer(request, response);
                return;
            }

            if ("modifier".equals(action)) {
                afficherModification(request, response);
                return;
            }

            lister(request, response);

        } catch (Exception e) {
            gererErreur(request, response, e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        try {
            if ("ajouter".equals(action)) {
                ajouter(request, response);
            } else if ("modifier".equals(action)) {
                modifier(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            }

        } catch (Exception e) {
            gererErreur(request, response, e);
        }
    }

    private void lister(HttpServletRequest request,
                        HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        List<RendezVous> rendezVous = service.lister();

        request.setAttribute("rendezVous", rendezVous);
        request.getRequestDispatcher("/WEB-INF/vue/rendez-vous.jsp")
               .forward(request, response);
    }

    private void ajouter(HttpServletRequest request,
                         HttpServletResponse response)
            throws SQLException, IOException {

        RendezVous rv = construireRendezVous(request);

        service.ajouter(rv);

        response.sendRedirect(
            request.getContextPath() + "/rendez-vous"
        );
    }

    private void modifier(HttpServletRequest request,
                          HttpServletResponse response)
            throws SQLException, IOException {

        RendezVous rv = construireRendezVous(request);

        rv.setId(Integer.parseInt(request.getParameter("id")));

        service.modifier(rv);

        response.sendRedirect(
            request.getContextPath() + "/rendez-vous"
        );
    }

    private void afficherModification(
            HttpServletRequest request,
            HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        RendezVous rv = service.trouverParId(id).orElse(null);

        if (rv == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        request.setAttribute("rendezVous", rv);

        request.getRequestDispatcher("/WEB-INF/vue/modifier-rendez-vous.jsp")
               .forward(request, response);
    }

    private void supprimer(HttpServletRequest request,
                           HttpServletResponse response)
            throws SQLException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        service.supprimer(id);

        response.sendRedirect(
            request.getContextPath() + "/rendez-vous"
        );
    }

    private RendezVous construireRendezVous(
            HttpServletRequest request) {

        int patientId = Integer.parseInt(
            request.getParameter("patientId")
        );

        int medecinId = Integer.parseInt(
            request.getParameter("medecinId")
        );

        LocalDateTime dateHeure = LocalDateTime.parse(
            request.getParameter("dateHeure")
        );

        int duree = Integer.parseInt(
            request.getParameter("duree")
        );

        String statut = request.getParameter("statut");

        return new RendezVous(
            patientId,
            medecinId,
            dateHeure,
            duree,
            statut
        );
    }

    private void gererErreur(HttpServletRequest request,
                             HttpServletResponse response,
                             Exception e)
            throws ServletException, IOException {

        e.printStackTrace();

        request.setAttribute("erreur", e.getMessage());

        request.getRequestDispatcher("/WEB-INF/vue/erreur.jsp")
               .forward(request, response);
    }
}