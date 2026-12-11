
package ma.estk.cabinet.service;

import java.util.List;

import ma.estk.cabinet.dao.MedecinDAO;
import ma.estk.cabinet.dao.impl.MedecinDAOImpl;
import ma.estk.cabinet.model.Medecin;

public class MedecinServiceImpl implements MedecinService {

    private MedecinDAO medecinDAO = new MedecinDAOImpl();

    @Override
    public void ajouterMedecin(Medecin medecin) {
        medecinDAO.ajouterMedecin(medecin);
    }

    @Override
    public void modifierMedecin(Medecin medecin) {
        medecinDAO.modifierMedecin(medecin);
    }

    @Override
    public void supprimerMedecin(int id) {
        medecinDAO.supprimerMedecin(id);
    }

    @Override
    public Medecin getMedecinById(int id) {
        return medecinDAO.getMedecinById(id);
    }

    @Override
    public List<Medecin> getAllMedecins() {
        return medecinDAO.getAllMedecins();
    }
}
