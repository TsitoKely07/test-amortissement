package main.dao;

import main.model.Amortissement;
import main.model.Database;
import main.model.Immobilisation;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ImmobilisationDAO {

    public List<Immobilisation> listerToutes() throws SQLException {
        String sql = "SELECT id, libelle, valeur_initiale, duree_vie, annee_debut " +
                "FROM immobilisation ORDER BY id DESC";
        List<Immobilisation> immobilisations = new ArrayList<>();

        try (Connection connection = ouvrirConnexion();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                immobilisations.add(new Immobilisation(resultSet.getLong("id"),
                        resultSet.getString("libelle"),
                        resultSet.getBigDecimal("valeur_initiale").doubleValue(),
                        resultSet.getInt("duree_vie"), resultSet.getInt("annee_debut")));
            }
        }
        return immobilisations;
    }

    public Immobilisation trouverParId(long id) throws SQLException {
        String sql = "SELECT libelle, valeur_initiale, duree_vie, annee_debut " +
                "FROM immobilisation WHERE id = ?";

        try (Connection connection = ouvrirConnexion();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setLong(1, id);
            try (ResultSet resultSet = statement.executeQuery()) {
                if (!resultSet.next()) {
                    return null;
                }
                return new Immobilisation(id, resultSet.getString("libelle"),
                        resultSet.getBigDecimal("valeur_initiale").doubleValue(),
                        resultSet.getInt("duree_vie"), resultSet.getInt("annee_debut"));
            }
        }
    }

    public List<Amortissement> trouverAmortissements(long immobilisationId) throws SQLException {
        String sql = "SELECT id, annee, montant_amortissement, amortissement_cumule, valeur_residuelle " +
                "FROM amortissement WHERE immobilisation_id = ? ORDER BY annee";
        List<Amortissement> amortissements = new ArrayList<>();

        try (Connection connection = ouvrirConnexion();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setLong(1, immobilisationId);
            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    double valeurResiduelle = resultSet.getBigDecimal("valeur_residuelle").doubleValue();
                    amortissements.add(new Amortissement(resultSet.getLong("id"), valeurResiduelle,
                            resultSet.getInt("annee"),
                            resultSet.getBigDecimal("montant_amortissement").doubleValue(),
                            resultSet.getBigDecimal("amortissement_cumule").doubleValue(), valeurResiduelle));
                }
            }
        }
        return amortissements;
    }

    private Connection ouvrirConnexion() throws SQLException {
        Connection connection = Database.getConnection();
        if (connection == null) {
            throw new SQLException("Impossible d'établir la connexion à la base de données.");
        }
        return connection;
    }

    public long enregistrer(Immobilisation immobilisation) throws SQLException {
        if (immobilisation == null) {
            throw new IllegalArgumentException("L'immobilisation est obligatoire.");
        }
        if (immobilisation.getLibelle() == null || immobilisation.getLibelle().trim().isEmpty()) {
            throw new IllegalArgumentException("Le libellé est obligatoire.");
        }
        if (!Double.isFinite(immobilisation.getValeurVoalohany()) || immobilisation.getValeurVoalohany() < 0) {
            throw new IllegalArgumentException("La valeur initiale doit être positive ou nulle.");
        }
        if (immobilisation.getDureeVie() <= 0) {
            throw new IllegalArgumentException("La durée de vie doit être supérieure à zéro.");
        }

        Amortissement[] amortissements = immobilisation.calculerAmmortissement();
        try (Connection conn = ouvrirConnexion()) {
            conn.setAutoCommit(false);
            try {
                long immobilisationId = insererImmobilisation(conn, immobilisation);
                insererAmortissements(conn, immobilisationId, amortissements);
                conn.commit();
                immobilisation.setId(immobilisationId);
                return immobilisationId;
            } catch (SQLException | RuntimeException e) {
                try {
                    conn.rollback();
                } catch (SQLException rollbackException) {
                    e.addSuppressed(rollbackException);
                }
                throw e;
            }
        }
    }

    private long insererImmobilisation(Connection connection, Immobilisation immobilisation) throws SQLException {
        String sql = "INSERT INTO immobilisation (libelle, valeur_initiale, duree_vie, annee_debut) " +
                "VALUES (?, ?, ?, ?) RETURNING id";

        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, immobilisation.getLibelle().trim());
            statement.setBigDecimal(2, BigDecimal.valueOf(immobilisation.getValeurVoalohany()));
            statement.setInt(3, immobilisation.getDureeVie());
            statement.setInt(4, immobilisation.getAnneeDebut());

            try (ResultSet resultSet = statement.executeQuery()) {
                if (!resultSet.next()) {
                    throw new SQLException("L'identifiant de l'immobilisation n'a pas été retourné.");
                }
                return resultSet.getLong("id");
            }
        }
    }

    private void insererAmortissements(Connection connection, long immobilisationId,
                                       Amortissement[] amortissements) throws SQLException {
        String sql = "INSERT INTO amortissement " +
                "(immobilisation_id, annee, montant_amortissement, amortissement_cumule, valeur_residuelle) " +
                "VALUES (?, ?, ?, ?, ?)";

        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            for (Amortissement amortissement : amortissements) {
                statement.setLong(1, immobilisationId);
                statement.setInt(2, amortissement.getAnnee());
                statement.setBigDecimal(3, BigDecimal.valueOf(amortissement.getAmortissement()));
                statement.setBigDecimal(4, BigDecimal.valueOf(amortissement.getAmortissement_cumule()));
                statement.setBigDecimal(5, BigDecimal.valueOf(amortissement.getValeur_residuelle()));
                statement.addBatch();
            }
            statement.executeBatch();
        }
    }
}