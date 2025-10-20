<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<!DOCTYPE html>
<html>
<head>
    <title>Liste des utilisateurs</title>
</head>
<body>
<h1>Liste des utilisateurs</h1>

<sql:setDataSource var="db"
                   driver="com.mysql.cj.jdbc.Driver"
                   url="jdbc:mysql://localhost:3306/TestDB"
                   user="root"
                   password=""/>

<sql:query dataSource="${db}" var="result">
    SELECT * FROM utilisateurs;
</sql:query>

<c:choose>
    <c:when test="${not empty result.rows}">
        <table border="1" cellpadding="5">
            <tr>
                <th>ID</th>
                <th>Nom</th>
                <th>Email</th>
            </tr>
            <c:forEach var="user" items="${result.rows}">
                <tr>
                    <td>${user.id}</td>
                    <td>${user.nom}</td>
                    <td>${user.email}</td>
                </tr>
            </c:forEach>
        </table>
    </c:when>
    <c:otherwise>
        <p style="color:red;">Aucun utilisateur trouvé dans la base de données.</p>
    </c:otherwise>
</c:choose>

<br/>
<a href="index.jsp">Retour à l'accueil</a>
</body>
</html>
