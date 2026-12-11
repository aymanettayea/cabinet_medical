package ma.estk.cabinet.dao;

import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import ma.estk.cabinet.model.RendezVous;

public interface RendezVousDao {

    List<RendezVous> lister() throws SQLException;

    Optional<RendezVous> trouverParId(int id) throws SQLException;

    void ajouter(RendezVous rendezVous) throws SQLException;

    void modifier(RendezVous rendezVous) throws SQLException;

    void supprimer(int id) throws SQLException;

    boolean existeChevauchement(
        int medecinId,
        LocalDateTime debut,
        LocalDateTime fin,
        int idExclu
    ) throws SQLException;
}