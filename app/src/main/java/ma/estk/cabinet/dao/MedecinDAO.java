
package ma.estk.cabinet.dao;

import java.util.List;
import ma.estk.cabinet.model.Medecin;

public interface MedecinDAO {

    void ajouterMedecin(Medecin medecin);

    void modifierMedecin(Medecin medecin);

    void supprimerMedecin(int id);

    Medecin getMedecinById(int id);

    List<Medecin> getAllMedecins();
}
