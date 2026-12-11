
package ma.estk.cabinet.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ma.estk.cabinet.dao.bridge.ConnexionJdbc;
import ma.estk.cabinet.dao.MedecinDAO;
import ma.estk.cabinet.model.Medecin;

public class MedecinDAOImpl implements MedecinDAO {

    @Override
    public void ajouterMedecin(Medecin medecin) {
        String sql = "INSERT INTO medecin (nom, prenom, specialite, telephone, email) VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = ConnexionJdbc.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, medecin.getNom());
            ps.setString(2, medecin.getPrenom());
            ps.setString(3, medecin.getSpecialite());
            ps.setString(4, medecin.getTelephone());
            ps.setString(5, medecin.getEmail());

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void modifierMedecin(Medecin medecin) {
        String sql = "UPDATE medecin SET nom=?, prenom=?, specialite=?, telephone=?, email=? WHERE id=?";

        try (Connection conn = ConnexionJdbc.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, medecin.getNom());
            ps.setString(2, medecin.getPrenom());
            ps.setString(3, medecin.getSpecialite());
            ps.setString(4, medecin.getTelephone());
            ps.setString(5, medecin.getEmail());
            ps.setInt(6, medecin.getId());

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void supprimerMedecin(int id) {
        String sql = "DELETE FROM medecin WHERE id=?";

        try (Connection conn = ConnexionJdbc.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Medecin getMedecinById(int id) {
        String sql = "SELECT * FROM medecin WHERE id=?";

        try (Connection conn = ConnexionJdbc.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Medecin m = new Medecin(
                        rs.getString("nom"),
                        rs.getString("prenom"),
                        rs.getString("specialite"),
                        rs.getString("telephone"),
                        rs.getString("email")
                    );
                    m.setId(rs.getInt("id"));
                    return m;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public List<Medecin> getAllMedecins() {
        List<Medecin> medecins = new ArrayList<>();
        String sql = "SELECT * FROM medecin";

        try (Connection conn = ConnexionJdbc.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Medecin m = new Medecin(
                    rs.getString("nom"),
                    rs.getString("prenom"),
                    rs.getString("specialite"),
                    rs.getString("telephone"),
                    rs.getString("email")
                );
                m.setId(rs.getInt("id"));
                medecins.add(m);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return medecins;
    }
}
