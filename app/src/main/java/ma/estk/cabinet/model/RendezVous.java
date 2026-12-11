package ma.estk.cabinet.model;

import java.time.LocalDateTime;

public class RendezVous {

    private int id;
    private int patientId;
    private int medecinId;
    private LocalDateTime dateHeure;
    private int duree;
    private String statut;

    // Constructeur vide
    public RendezVous() {
    }

    // Constructeur avec paramètres
    public RendezVous(int patientId, int medecinId,
                      LocalDateTime dateHeure, int duree,
                      String statut) {
        this.patientId = patientId;
        this.medecinId = medecinId;
        this.dateHeure = dateHeure;
        this.duree = duree;
        this.statut = statut;
    }

    // Getters et Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getPatientId() {
        return patientId;
    }

    public void setPatientId(int patientId) {
        this.patientId = patientId;
    }

    public int getMedecinId() {
        return medecinId;
    }

    public void setMedecinId(int medecinId) {
        this.medecinId = medecinId;
    }

    public LocalDateTime getDateHeure() {
        return dateHeure;
    }

    public void setDateHeure(LocalDateTime dateHeure) {
        this.dateHeure = dateHeure;
    }

    public int getDuree() {
        return duree;
    }

    public void setDuree(int duree) {
        this.duree = duree;
    }

    public String getStatut() {
        return statut;
    }

    public void setStatut(String statut) {
        this.statut = statut;
    }
}