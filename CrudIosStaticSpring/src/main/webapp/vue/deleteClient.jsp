<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Client</title>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
        border: 1px solid #ddd;
        border-radius: 5px;
        background-color: #fff;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    }
    .header {
        background-color: #dc3545;
        color: #fff;
        padding: 15px;
        text-align: center;
        font-weight: bold;
        border-radius: 5px 5px 0 0;
    }
    .content {
        padding: 20px 0;
        text-align: center;
    }
    .button-group {
        display: flex;
        justify-content: flex-end;
        padding-top: 20px;
    }
    .button {
        padding: 10px 20px;
        border: 1px solid #ccc;
        border-radius: 4px;
        cursor: pointer;
        text-decoration: none;
        transition: background-color 0.3s ease;
    }
    .button-danger {
        background-color: #dc3545;
        color: #fff;
        border-color: #dc3545;
    }
    .button-danger:hover {
        background-color: #c82333;
    }
    .button-cancel {
        background-color: #fff;
        color: #333;
        border-color: #333;
        margin-right: 10px;
    }
    .button-cancel:hover {
        background-color: #e2e6ea;
    }
</style>
</head>
<body>
  <div class="container">
    <div class="header">
      Confirmation de suppression
    </div>

    <div class="content">
      <p>Tu veux supprimer <strong>${pm.nom}</strong> ?</p>

      <form method="POST" action="DeleteClient.do?idClient=${pm.idClient}" style="margin:0;">
        <div class="button-group">
          <a class="button button-cancel" href="clients.do" role="button">Annuler</a>
          <button type="submit" class="button button-danger">Supprimer</button>
        </div>
      </form>
    </div>
  </div>
</body>
</html>
