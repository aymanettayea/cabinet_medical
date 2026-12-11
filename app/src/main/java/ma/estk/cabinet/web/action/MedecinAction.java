
package ma.estk.cabinet.web.action;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import ma.estk.cabinet.model.Medecin;
import ma.estk.cabinet.service.MedecinService;
import ma.estk.cabinet.service.MedecinServiceImpl;

@WebServlet("/medecins")
public class MedecinAction extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private MedecinService medecinService = new MedecinServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            if ("ajouter".equals(action)) {

                request.getRequestDispatcher(
                    "/WEB-INF/vue/ajouterMedecin.jsp"
                ).forward(request, response);

            } else {

                request.setAttribute(
                    "medecins",
                    medecinService.getAllMedecins()
                );

                request.getRequestDispatcher(
                    "/WEB-INF/vue/listeMedecins.jsp"
                ).forward(request, response);
            }

        } catch (Exception e) {
            afficherErreur(request, response, e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            String nom = request.getParameter("nom");
            String prenom = request.getParameter("prenom");
            String specialite = request.getParameter("specialite");
            String telephone = request.getParameter("telephone");
            String email = request.getParameter("email");

            Medecin medecin = new Medecin(
                nom, prenom, specialite, telephone, email
            );

            medecinService.ajouterMedecin(medecin);

            response.sendRedirect(
                request.getContextPath() + "/medecins"
            );

        } catch (Exception e) {
            afficherErreur(request, response, e);
        }
    }

    private void afficherErreur(HttpServletRequest request,
                                HttpServletResponse response,
                                Exception e)
            throws ServletException, IOException {

        getServletContext().log("Erreur dans MedecinAction", e);

        response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);

        request.setAttribute(
            "messageErreur",
            "Une erreur est survenue. Veuillez réessayer."
        );

        request.getRequestDispatcher(
            "/WEB-INF/vue/erreur.jsp"
        ).forward(request, response);
    }
}
