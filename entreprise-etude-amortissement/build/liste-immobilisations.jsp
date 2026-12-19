<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.Locale, main.model.Immobilisation" %>
<%!
    private String echapperHtml(String texte) {
        if (texte == null) {
            return "";
        }
        return texte.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }

    private String formaterMontant(double montant) {
        return String.format(Locale.FRANCE, "%,.2f", montant);
    }
%>
<%
    List<Immobilisation> immobilisations = (List<Immobilisation>) request.getAttribute("immobilisations");
    if (immobilisations == null) {
        response.sendError(HttpServletResponse.SC_NOT_FOUND, "La liste des immobilisations est indisponible.");
        return;
    }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Liste des immobilisations</title>
    <style>
        * { box-sizing: border-box; }
        body { margin: 0; padding: 32px 16px; background: #f3f6fa; color: #1f2937; font-family: Arial, sans-serif; }
        main { max-width: 1100px; margin: 0 auto; padding: 28px; background: #fff; border-radius: 12px; box-shadow: 0 8px 28px #17255414; }
        h1 { margin: 0 0 20px; color: #163b68; }
        .table-wrap { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 13px 15px; border-bottom: 1px solid #e2e8f0; text-align: left; white-space: nowrap; }
        th { background: #eff6ff; color: #163b68; }
        td:nth-child(2) { text-align: right; }
        tbody tr:last-child td { border-bottom: 0; }
        a { color: #1d4ed8; font-weight: 600; }
        .empty { padding: 18px; background: #f8fafc; border-radius: 8px; color: #526174; }
        .actions { margin-top: 20px; }
        .button { display: inline-block; padding: 11px 16px; border-radius: 6px; background: #1d4ed8; color: #fff; text-decoration: none; }
        .button:hover { background: #1e40af; }
    </style>
</head>
<body>
<main>
    <h1>Liste des immobilisations</h1>
    <% if (immobilisations.isEmpty()) { %>
    <p class="empty">Aucune immobilisation n'a encore été enregistrée.</p>
    <% } else { %>
    <div class="table-wrap">
        <table>
            <thead>
            <tr>
                <th>Immobilisation</th>
                <th>Valeur initiale</th>
                <th>Durée de vie</th>
                <th>Année de début</th>
                <th>Échéancier</th>
            </tr>
            </thead>
            <tbody>
            <% for (Immobilisation immobilisation : immobilisations) { %>
            <tr>
                <td><a href="<%= request.getContextPath() %>/immobilisation?id=<%= immobilisation.getId() %>"><%= echapperHtml(immobilisation.getLibelle()) %></a></td>
                <td><%= formaterMontant(immobilisation.getValeurVoalohany()) %></td>
                <td><%= immobilisation.getDureeVie() %> ans</td>
                <td><%= immobilisation.getAnneeDebut() %></td>
                <td><a href="<%= request.getContextPath() %>/immobilisation?id=<%= immobilisation.getId() %>">Voir le tableau</a></td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>
    <% } %>
    <div class="actions">
        <a class="button" href="<%= request.getContextPath() %>/saisie.jsp">Ajouter une immobilisation</a>
    </div>
</main>
</body>
</html>