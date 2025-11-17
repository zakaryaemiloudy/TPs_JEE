<html
lang="en">
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Mettre à jour les informations du client</title>
<style>
    body {
        font-family: sans-serif;
        background-color: #f4f4f4;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
    .container {
        width: 100%;
        max-width: 500px;
        padding: 20px;
        border: 1px solid #ccc;
        border-radius: 5px;
        background-color: #fff;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    }
    .header {
        background-color: #007bff;
        color: #fff;
        padding: 15px;
        text-align: center;
        font-weight: bold;
        border-radius: 5px 5px 0 0;
    }
    .content {
        padding: 20px 0;
    }
    .form-group {
        margin-bottom: 15px;
    }
    .form-group label {
        display: block;
        margin-bottom: 5px;
        font-weight: bold;
    }
    .form-control {
        width: 95%;
        padding: 8px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }
    .button-primary {
        background-color: #007bff;
        color: #fff;
        padding: 10px 20px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
    }
    .button-primary:hover {
        background-color: #0056b3;
    }
    .actions { text-align: right; margin-top: 10px; }
</style>
</head>
<body>
  <div class="container">
    <div class="header">
      Mettre à jour les informations du client
    </div>

    <div class="content">
      <form method="POST" action="${pageContext.request.contextPath}/EditClient.do?idClient=${pm.idClient}">
        <div class="form-group">
          <label for="nom">Nom Client :</label>
          <input type="text" id="nom" name="nom" class="form-control" value="${pm.nom}" />
        </div>

        <div class="form-group">
          <label for="prenom">Prénom Client :</label>
          <input type="text" id="prenom" name="prenom" class="form-control" value="${pm.prenom}" />
        </div>

        <div class="form-group">
          <label for="age">Âge :</label>
          <input type="text" id="age" name="age" class="form-control" value="${pm.age}" />
        </div>

        <div class="actions">
          <button type="submit" class="button-primary">Modifier</button>
        </div>
      </form>
    </div>
  </div>
</body>
</html>
