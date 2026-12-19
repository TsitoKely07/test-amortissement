package main.model;

public class Amortissement {
    private long id;
    private double valeur_residuelle;
    private int annee;
    private double amortissement;
    private double amortissement_cumule;
    private double valeur_comptable;



    public Amortissement(long id, double valeur_residuelle, int annee, double amortissement, double amortissement_cumule, double valeur_comptable) {
        this.id = id;
        this.valeur_residuelle = valeur_residuelle;
        this.annee = annee;
        this.amortissement = amortissement;
        this.amortissement_cumule = amortissement_cumule;
        this.valeur_comptable = valeur_comptable;
    }


    public long getId() {
        return id;
    }

    public void setId(long id) {
        this.id = id;
    }

    public double getValeur_residuelle() {
        return valeur_residuelle;
    }

    public void setValeur_residuelle(double valeur_residuelle) {
        this.valeur_residuelle = valeur_residuelle;
    }

    public int getAnnee() {
        return annee;
    }

    public void setAnnee(int annee) {
        this.annee = annee;
    }

    public double getAmortissement() {
        return amortissement;
    }

    public void setAmortissement(double amortissement) {
        this.amortissement = amortissement;
    }

    public double getAmortissement_cumule() {
        return amortissement_cumule;
    }

    public void setAmortissement_cumule(double amortissement_cumule) {
        this.amortissement_cumule = amortissement_cumule;
    }

    public double getValeur_comptable() {
        return valeur_comptable;
    }

    public void setValeur_comptable(double valeur_comptable) {
        this.valeur_comptable = valeur_comptable;
    }


}
