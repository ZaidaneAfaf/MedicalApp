<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Calcul du nombre de mots</title>
</head>
<body>
    <h1>Compteur de mots</h1>
    
    <%-- Formulaire pour entrer la chaine de caractères --%>
    <form method="post">
        <label for="inputText">Entrez une chaîne de caractères :</label><br>
        <textarea name="inputText" id="inputText" rows="4" cols="50"></textarea><br><br>
        <input type="submit" value="Calculer le nombre de mots"> 
    </form>
    
        <%
        // Vérifier si l'utilisateur a soumis une chaîne de caractères
        String inputText = request.getParameter("inputText");
        if (inputText != null && !inputText.trim().isEmpty()) {
            // Séparer les mots par les espaces
            String[] words = inputText.trim().split("\\s+");
            int wordCount = words.length;

            // Afficher le résultat
            out.println("<p>Nombre de mots dans la chaîne : " + wordCount + "</p>");
        } else if (inputText != null) {
            // Message si la chaîne est vide
            out.println("<p>Aucune chaîne de caractères entrée.</p>");
        }
    %>
</body>
</html>