package main.model;

import java.util.*;

public class Immobilisation {
    private long id;
    private String libelle;
    private double valeurVoalohany;
    private int dureeVie;
    private int anneeDebut;

    public Immobilisation(long id, String libelle, double valeurVoalohany, int dureeVie, int anneeDebut) {
        this.id = id;
        this.libelle = libelle;
        this.valeurVoalohany = valeurVoalohany;
        this.dureeVie = dureeVie;
        this.anneeDebut = anneeDebut;
    }

    public long getId() {
        return id;
    }


    public void setId(long id) {
        this.id = id;
    }



    public String getLibelle() {
        return libelle;
    }

    public void setLibelle(String libelle) {
        this.libelle = libelle;
    }

    public double getValeurVoalohany() {
        return valeurVoalohany;
    }

    public void setValeurVoalohany(double valeurVoalohany) {
        this.valeurVoalohany = valeurVoalohany;
    }

    public int getDureeVie() {
        return dureeVie;
    }

    public void setDureeVie(int dureeVie) {
        this.dureeVie = dureeVie;
    }

public int getAnneeDebut() {
        return anneeDebut;
    }

    public void setAnneeDebut(int anneeDebut) {
        this.anneeDebut = anneeDebut;
    }



    public Amortissement[] calculerAmmortissement(){
        Amortissement[] amortissements =new Amortissement[this.dureeVie];
        double ammortissement =this.valeurVoalohany / this.dureeVie;

        for(int i=0 ; i<this.dureeVie ; i++){
           int anneeCourante = this.anneeDebut + i;
           double amortissementCumule = ammortissement * (i + 1);
            double valeurResiduelle = this.valeurVoalohany - amortissementCumule;
            amortissements[i] = new Amortissement(i + 1, valeurResiduelle, anneeCourante, ammortissement, amortissementCumule, valeurResiduelle);
        }

        return amortissements;
    }
}
