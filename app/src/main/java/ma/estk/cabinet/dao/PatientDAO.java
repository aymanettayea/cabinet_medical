package ma.estk.cabinet.dao;

import java.util.List;
import ma.estk.cabinet.model.Patient;
public interface PatientDAO {
    void ajouter(Patient p);
    void modifier(Patient p);
    void supprimer(int id);
    Patient trouverParId(int id);
    List<Patient> lister();
    List<Patient> rechercher(String motCle);
}