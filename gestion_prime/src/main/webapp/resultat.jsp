<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>


	<h1>Resultat</h1>
<p>
    Bonjour ${user.nom} ${user.prenom} votre prime est : ${user.prime}
</p>

	
</body>
</html>