<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.Locale, main.model.Amortissement, main.model.Immobilisation" %>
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
    Immobilisation immobilisation = (Immobilisation) request.getAttribute("immobilisation");
    List<Amortissement> amortissements = (List<Amortissement>) request.getAttribute("amortissements");
    if (immobilisation == null || amortissements == null) {
        response.sendError(HttpServletResponse.SC_NOT_FOUND, "Aucun échéancier à afficher.");
        return;
    }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Échéancier d'amortissement</title>
    <style>
        * { box-sizing: border-box; }
        body { margin: 0; padding: 32px 16px; background: #f3f6fa; color: #1f2937; font-family: Arial, sans-serif; }
        main { max-width: 1000px; margin: 0 auto; }
        .card { margin-bottom: 22px; padding: 26px; background: #fff; border-radius: 12px; box-shadow: 0 8px 28px #17255414; }
        h1 { margin: 0 0 20px; color: #163b68; }
        .details { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 16px; }
        .detail { padding: 14px; background: #f8fafc; border-radius: 8px; }
        .detail span { display: block; margin-bottom: 6px; color: #64748b; font-size: .9rem; }
        .detail strong { font-size: 1.05rem; }
        .table-wrap { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 13px 15px; border-bottom: 1px solid #e2e8f0; text-align: right; white-space: nowrap; }
        th { background: #eff6ff; color: #163b68; }
        th:first-child, td:first-child { text-align: center; }
        tbody tr:last-child td { border-bottom: 0; }
        .actions { margin-top: 20px; }
        .button { display: inline-block; padding: 11px 16px; border-radius: 6px; background: #1d4ed8; color: #fff; font-weight: 600; text-decoration: none; }
        .button:hover { background: #1e40af; }
    </style>
</head>
<body>
<main>
    <section class="card">
        <h1>Échéancier d'amortissement</h1>
        <div class="details">
            <div class="detail"><span>Immobilisation</span><strong><%= echapperHtml(immobilisation.getLibelle()) %></strong></div>
            <div class="detail"><span>Valeur initiale</span><strong><%= formaterMontant(immobilisation.getValeurVoalohany()) %></strong></div>
            <div class="detail"><span>Durée de vie</span><strong><%= immobilisation.getDureeVie() %> ans</strong></div>
            <div class="detail"><span>Année de début</span><strong><%= immobilisation.getAnneeDebut() %></strong></div>
        </div>
    </section>

    <section class="card">
        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>Année</th>
                    <th>Amortissement</th>
                    <th>Amortissement cumulé</th>
                    <th>VNC</th>
                </tr>
                </thead>
                <tbody>
                <% for (Amortissement amortissement : amortissements) { %>
                <tr>
                    <td><%= amortissement.getAnnee() %></td>

                    <td><%= formaterMontant(amortissement.getAmortissement()) %></td>
                    <td><%= formaterMontant(amortissement.getAmortissement_cumule()) %></td>
                    <td><%= formaterMontant(amortissement.getValeur_comptable()) %></td>
                   
                <% } %>
                </tbody>
            </table>
        </div>
        <div class="actions">
            <a class="button" href="<%= request.getContextPath() %>/immobilisation">Retour à la liste</a>
            <a class="button" href="<%= request.getContextPath() %>/saisie.jsp">Saisir une autre immobilisation</a>
        </div>
    </section>
</main>
</body>
</html>