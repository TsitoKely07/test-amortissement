package main.servlet;

import main.dao.ImmobilisationDAO;
import main.model.Amortissement;
import main.model.Immobilisation;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

public class ImmobilisationServlet extends HttpServlet {

    private final ImmobilisationDAO immobilisationDAO = new ImmobilisationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            try {
                List<Immobilisation> immobilisations = immobilisationDAO.listerToutes();
                request.setAttribute("immobilisations", immobilisations);
                request.getRequestDispatcher("/liste-immobilisations.jsp").forward(request, response);
            } catch (SQLException e) {
                throw new ServletException("Erreur lors du chargement des immobilisations.", e);
            }
            return;
        }

        try {
            long id = Long.parseLong(idParam);
            if (id <= 0) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "L'identifiant doit être positif.");
                return;
            }

            Immobilisation immobilisation = immobilisationDAO.trouverParId(id);
            if (immobilisation == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Immobilisation introuvable.");
                return;
            }

            List<Amortissement> amortissements = immobilisationDAO.trouverAmortissements(id);
            request.setAttribute("immobilisation", immobilisation);
            request.setAttribute("amortissements", amortissements);
            request.getRequestDispatcher("/tableau-amort.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "L'identifiant de l'immobilisation est invalide.");
        } catch (SQLException e) {
            throw new ServletException("Erreur lors du chargement du tableau d'amortissement.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String libelle = request.getParameter("libelle");
        if (libelle == null || libelle.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Le libellé est obligatoire.");
            return;
        }

        try {
            double valeurInitiale = Double.parseDouble(request.getParameter("valeurInitiale"));
            int dureeVie = Integer.parseInt(request.getParameter("dureeVie"));
            int anneeDebut = Integer.parseInt(request.getParameter("anneeDebut"));

            if (!Double.isFinite(valeurInitiale) || valeurInitiale < 0 || dureeVie <= 0) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                        "La valeur initiale doit être positive ou nulle et la durée doit être supérieure à zéro.");
                return;
            }

            Immobilisation immobilisation = new Immobilisation(0, libelle.trim(), valeurInitiale,
                    dureeVie, anneeDebut);
            long id = immobilisationDAO.enregistrer(immobilisation);
            String destination = request.getContextPath() + "/immobilisation?id=" + id;
            response.sendRedirect(response.encodeRedirectURL(destination));
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Les champs valeur initiale, durée de vie et année de début doivent être numériques.");
        } catch (IllegalArgumentException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, e.getMessage());
        } catch (SQLException e) {
            throw new ServletException("Erreur lors de l'enregistrement de l'immobilisation.", e);
        }
    }
}