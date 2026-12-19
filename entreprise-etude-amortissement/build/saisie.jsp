<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Saisie d'une immobilisation</title>
    <style>
        * { box-sizing: border-box; }
        body { margin: 0; padding: 32px 16px; background: #f3f6fa; color: #1f2937; font-family: Arial, sans-serif; }
        main { max-width: 680px; margin: 0 auto; padding: 32px; background: #fff; border-radius: 12px; box-shadow: 0 8px 28px #17255414; }
        h1 { margin-top: 0; color: #163b68; }
        p { color: #526174; line-height: 1.5; }
        label { display: block; margin: 18px 0 7px; font-weight: 600; }
        input { width: 100%; padding: 11px 12px; border: 1px solid #cbd5e1; border-radius: 6px; font-size: 1rem; }
        input:focus { outline: 2px solid #93c5fd; border-color: #2563eb; }
        button { margin-top: 24px; padding: 12px 18px; border: 0; border-radius: 6px; background: #1d4ed8; color: #fff; font-size: 1rem; font-weight: 600; cursor: pointer; }
        button:hover { background: #1e40af; }
    </style>
</head>
<body>
<main>
    <h1>Nouvelle immobilisation</h1>
    <p>Renseignez les informations de l'immobilisation pour calculer son échéancier d'amortissement linéaire.</p>
    <form action="<%= request.getContextPath() %>/immobilisation" method="post">
        <label for="libelle">Libellé</label>
        <input id="libelle" name="libelle" type="text" maxlength="255" required>

        <label for="valeurInitiale">Valeur initiale</label>
        <input id="valeurInitiale" name="valeurInitiale" type="number" min="0" step="0.01" required>

        <label for="dureeVie">Durée de vie (années)</label>
        <input id="dureeVie" name="dureeVie" type="number" min="1" step="1" required>

        <label for="anneeDebut">Année de début</label>
        <input id="anneeDebut" name="anneeDebut" type="number" min="1" step="1" required>

        <button type="submit">Enregistrer et afficher l'échéancier</button>
    </form>
</main>
</body>
</html>