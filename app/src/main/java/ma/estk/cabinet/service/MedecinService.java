
package ma.estk.cabinet.service;

import java.util.List;
import ma.estk.cabinet.model.Medecin;

public interface MedecinService {

    void ajouterMedecin(Medecin medecin);

    void modifierMedecin(Medecin medecin);

    void supprimerMedecin(int id);

    Medecin getMedecinById(int id);

    List<Medecin> getAllMedecins();
}
