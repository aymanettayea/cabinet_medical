package ma.estk.cabinet.service;

import java.sql.SQLException;
import java.util.List;
import java.util.Optional;

import ma.estk.cabinet.dao.RendezVousDao;
import ma.estk.cabinet.dao.impl.RendezVousDaoImpl;
import ma.estk.cabinet.model.RendezVous;

public class RendezVousService {

    private final RendezVousDao rendezVousDao;

    public RendezVousService() {
        this.rendezVousDao = new RendezVousDaoImpl();
    }

    public List<RendezVous> lister() throws SQLException {
        return rendezVousDao.lister();
    }

    public Optional<RendezVous> trouverParId(int id) throws SQLException {
        verifierId(id);
        return rendezVousDao.trouverParId(id);
    }

    public void ajouter(RendezVous rendezVous) throws SQLException {
        verifierRendezVous(rendezVous);

        if (!"ANNULE".equals(rendezVous.getStatut())) {
            verifierChevauchement(rendezVous, 0);
        }

        rendezVousDao.ajouter(rendezVous);
    }

    public void modifier(RendezVous rendezVous) throws SQLException {
        verifierRendezVous(rendezVous);
        verifierId(rendezVous.getId());

        if (!"ANNULE".equals(rendezVous.getStatut())) {
            verifierChevauchement(rendezVous, rendezVous.getId());
        }

        rendezVousDao.modifier(rendezVous);
    }

    public void supprimer(int id) throws SQLException {
        verifierId(id);
        rendezVousDao.supprimer(id);
    }

    private void verifierRendezVous(RendezVous rendezVous) {

        if (rendezVous == null) {
            throw new IllegalArgumentException("Rendez-vous obligatoire.");
        }

        if (rendezVous.getPatientId() <= 0) {
            throw new IllegalArgumentException("Patient invalide.");
        }

        if (rendezVous.getMedecinId() <= 0) {
            throw new IllegalArgumentException("Médecin invalide.");
        }

        if (rendezVous.getDateHeure() == null) {
            throw new IllegalArgumentException("Date et heure obligatoires.");
        }

        if (rendezVous.getDuree() <= 0) {
            throw new IllegalArgumentException("Durée invalide.");
        }

        String statut = rendezVous.getStatut();

        if (!"EN_ATTENTE".equals(statut)
                && !"CONFIRME".equals(statut)
                && !"ANNULE".equals(statut)) {
            throw new IllegalArgumentException("Statut invalide.");
        }
    }

    private void verifierChevauchement(
            RendezVous rendezVous, int idExclu) throws SQLException {

        var debut = rendezVous.getDateHeure();
        var fin = debut.plusMinutes(rendezVous.getDuree());

        boolean chevauchement = rendezVousDao.existeChevauchement(
                rendezVous.getMedecinId(),
                debut,
                fin,
                idExclu
        );

        if (chevauchement) {
            throw new IllegalArgumentException(
                    "Ce médecin a déjà un rendez-vous pendant cette période."
            );
        }
    }

    private void verifierId(int id) {
        if (id <= 0) {
            throw new IllegalArgumentException("Identifiant invalide.");
        }
    }
}