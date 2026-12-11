package ma.estk.cabinet.dao.impl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import ma.estk.cabinet.dao.PatientDAO;
import ma.estk.cabinet.dao.bridge.ConnexionJdbc;
import ma.estk.cabinet.model.Patient;


public class PatientDAOImpl implements PatientDAO {

    @Override
    public void ajouter(Patient p) {
        String sql = "INSERT INTO patient (nom, prenom, telephone, email, date_naissance) "
                   + "VALUES (?, ?, ?, ?, ?)";
        try (Connection con = ConnexionJdbc.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getNom());
            ps.setString(2, p.getPrenom());
            ps.setString(3, p.getTelephone());
            ps.setString(4, p.getEmail());
            ps.setDate(5, p.getDateNaissance());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur ajout patient", e);
        }
    }

    @Override
    public void modifier(Patient p) {
        String sql = "UPDATE patient SET nom=?, prenom=?, telephone=?, email=?, "
                   + "date_naissance=? WHERE id=?";
        try (Connection con = ConnexionJdbc.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getNom());
            ps.setString(2, p.getPrenom());
            ps.setString(3, p.getTelephone());
            ps.setString(4, p.getEmail());
            ps.setDate(5, p.getDateNaissance());
            ps.setInt(6, p.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur modification patient", e);
        }
    }

    @Override
    public void supprimer(int id) {
        String sql = "DELETE FROM patient WHERE id=?";
        try (Connection con = ConnexionJdbc.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Impossible de supprimer ce patient "
                + "(il a peut-être des rendez-vous)", e);
        }
    }

    @Override
    public Patient trouverParId(int id) {
        String sql = "SELECT * FROM patient WHERE id=?";
        try (Connection con = ConnexionJdbc.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapper(rs);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Erreur recherche par id", e);
        }
        return null;
    }

    @Override
    public List<Patient> lister() {
        List<Patient> liste = new ArrayList<>();
        String sql = "SELECT * FROM patient ORDER BY nom, prenom";
        try (Connection con = ConnexionJdbc.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) liste.add(mapper(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur liste patients", e);
        }
        return liste;
    }

    @Override
    public List<Patient> rechercher(String motCle) {
        List<Patient> liste = new ArrayList<>();
        String sql = "SELECT * FROM patient WHERE nom LIKE ? OR prenom LIKE ? "
                   + "OR telephone LIKE ? OR email LIKE ? ORDER BY nom, prenom";
        try (Connection con = ConnexionJdbc.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            String motif = "%" + motCle + "%";
            for (int i = 1; i <= 4; i++) ps.setString(i, motif);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) liste.add(mapper(rs));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Erreur recherche patients", e);
        }
        return liste;
    }

    private Patient mapper(ResultSet rs) throws SQLException {
        return new Patient(
            rs.getInt("id"),
            rs.getString("nom"),
            rs.getString("prenom"),
            rs.getString("telephone"),
            rs.getString("email"),
            rs.getDate("date_naissance"));
    }
}