<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>Date et Heure</title>
</head>
<body>
<h1>Date et heure actuelles</h1>

<p>Date complète :
    <fmt:formatDate value="<%= new java.util.Date() %>" pattern="EEEE dd MMMM yyyy HH:mm:ss"/>
</p>

<a href="index.jsp">Retour à l'accueil</a>
</body>
</html>

