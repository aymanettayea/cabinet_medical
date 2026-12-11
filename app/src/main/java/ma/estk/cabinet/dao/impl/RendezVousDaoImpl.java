package ma.estk.cabinet.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import ma.estk.cabinet.dao.RendezVousDao;
import ma.estk.cabinet.dao.bridge.ConnexionJdbc;
import ma.estk.cabinet.model.RendezVous;

public class RendezVousDaoImpl implements RendezVousDao {

    @Override
    public List<RendezVous> lister() throws SQLException {

        List<RendezVous> liste = new ArrayList<>();

        String sql = "SELECT * FROM rendez_vous ORDER BY date_heure";

        try (Connection conn = ConnexionJdbc.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                RendezVous rdv = new RendezVous();

                rdv.setId(rs.getInt("id"));
                rdv.setPatientId(rs.getInt("patient_id"));
                rdv.setMedecinId(rs.getInt("medecin_id"));
                rdv.setDateHeure(
                    rs.getTimestamp("date_heure").toLocalDateTime()
                );
                rdv.setDuree(rs.getInt("duree"));
                rdv.setStatut(rs.getString("statut"));

                liste.add(rdv);
            }
        }

        return liste;
    }

    @Override
    public Optional<RendezVous> trouverParId(int id)
            throws SQLException {

        String sql = "SELECT * FROM rendez_vous WHERE id = ?";

        try (Connection conn = ConnexionJdbc.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    RendezVous rdv = new RendezVous();

                    rdv.setId(rs.getInt("id"));
                    rdv.setPatientId(rs.getInt("patient_id"));
                    rdv.setMedecinId(rs.getInt("medecin_id"));
                    rdv.setDateHeure(
                        rs.getTimestamp("date_heure").toLocalDateTime()
                    );
                    rdv.setDuree(rs.getInt("duree"));
                    rdv.setStatut(rs.getString("statut"));

                    return Optional.of(rdv);
                }
            }
        }

        return Optional.empty();
    }

    @Override
    public void ajouter(RendezVous rendezVous) throws SQLException {

        String sql = "INSERT INTO rendez_vous "
            + "(patient_id, medecin_id, date_heure, duree, statut) "
            + "VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = ConnexionJdbc.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, rendezVous.getPatientId());
            ps.setInt(2, rendezVous.getMedecinId());
            ps.setTimestamp(
                3, Timestamp.valueOf(rendezVous.getDateHeure())
            );
            ps.setInt(4, rendezVous.getDuree());
            ps.setString(5, rendezVous.getStatut());

            ps.executeUpdate();
        }
    }

    @Override
    public void modifier(RendezVous rendezVous) throws SQLException {

        String sql = "UPDATE rendez_vous SET "
            + "patient_id = ?, medecin_id = ?, date_heure = ?, "
            + "duree = ?, statut = ? WHERE id = ?";

        try (Connection conn = ConnexionJdbc.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, rendezVous.getPatientId());
            ps.setInt(2, rendezVous.getMedecinId());
            ps.setTimestamp(
                3, Timestamp.valueOf(rendezVous.getDateHeure())
            );
            ps.setInt(4, rendezVous.getDuree());
            ps.setString(5, rendezVous.getStatut());
            ps.setInt(6, rendezVous.getId());

            ps.executeUpdate();
        }
    }

    @Override
    public void supprimer(int id) throws SQLException {

        String sql = "DELETE FROM rendez_vous WHERE id = ?";

        try (Connection conn = ConnexionJdbc.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    // Vérifier le chevauchement des rendez-vous
    @Override
    public boolean existeChevauchement(
            int medecinId,
            LocalDateTime debut,
            LocalDateTime fin,
            int idExclu) throws SQLException {

        String sql = "SELECT COUNT(*) FROM rendez_vous "
            + "WHERE medecin_id = ? "
            + "AND statut <> 'ANNULE' "
            + "AND date_heure < ? "
            + "AND DATE_ADD(date_heure, INTERVAL duree MINUTE) > ? "
            + "AND id <> ?";

        try (Connection conn = ConnexionJdbc.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, medecinId);
            ps.setTimestamp(2, Timestamp.valueOf(fin));
            ps.setTimestamp(3, Timestamp.valueOf(debut));
            ps.setInt(4, idExclu);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }

        return false;
    }
}