<!-- html -->
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Liste des Clients</title>
  <style>
    /* Layout */
    .custom-container { max-width: 900px; margin: 2rem auto; padding: 0 1rem; }
    .card { background: #fff; border: 1px solid #e0e0e0; border-radius: 6px; box-shadow: 0 2px 6px rgba(0,0,0,0.06); overflow: hidden; }
    .card-header { background: #007bff; color: #fff; padding: 12px 16px; font-size: 1.1rem; }
    .card-body { padding: 16px; }

    /* Form */
    .form-row { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; margin-bottom: 12px; }
    .form-label { margin-right: 8px; font-weight: 600; }
    .form-control { padding: 8px 10px; border: 1px solid #ccc; border-radius: 4px; min-width: 200px; }

    /* Buttons (anchors used as buttons) */
    .btn { display: inline-block; padding: 8px 12px; border-radius: 4px; text-decoration: none; color: #fff; font-weight: 600; cursor: pointer; }
    .btn-primary { background: #007bff; }
    .btn-warning { background: #ffc107; color: #111; }
    .btn-success { background: #28a745; }
    .btn-danger { background: #dc3545; }

    /* Table */
    .table { width: 100%; border-collapse: collapse; margin-top: 12px; }
    .table th, .table td { border: 1px solid #ddd; padding: 10px; text-align: center; vertical-align: middle; }
    .table thead th { background: #f5f5f5; font-weight: 700; }
    .text-center { text-align: center; }

    /* Small helpers */
    .muted { color: #666; font-size: 0.9rem; }
    a.btn { line-height: 1; } /* make anchor-buttons compact */
  </style>
</head>
<body>
  <div class="custom-container">

    <div class="card">

      <div class="card-header">
        Liste des Clients
      </div>

      <div class="card-body">

        <form method="get" action="clients.do" class="form-row" role="search">
          <label for="client" class="form-label">Client :</label>
          <input type="text" name="motCle" id="client" class="form-control" placeholder="Nom du client" />
          <button type="submit" class="btn btn-primary">Chercher</button>
          <a class="btn btn-warning" href="addClient.do">Nouveau Client</a>
        </form>

        <table class="table" aria-describedby="clients">
          <thead>
            <tr>
              <th>ID</th>
              <th>Nom</th>
              <th>Prénom</th>
              <th>Âge</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            <c:choose>
              <c:when test="${empty pm}">
                <tr>
                  <td colspan="5" class="text-center">Aucun client trouvé.</td>
                </tr>
              </c:when>
              <c:otherwise>
                <c:forEach items="${pm}" var="client" varStatus="loop">
                  <tr>
                    <td>${loop.count}</td>
                    <td>${client.nom}</td>
                    <td>${client.prenom}</td>
                    <td>${client.age}</td>
                    <td>
                      <a class="btn btn-success" href="EditClient.do?idClient=${client.idClient}">Éditer</a>
                      <a class="btn btn-danger" href="DeleteClient.do?idClient=${client.idClient}">Supprimer</a>
                    </td>
                  </tr>
                </c:forEach>
              </c:otherwise>
            </c:choose>
          </tbody>
        </table>

      </div>
    </div>
  </div>
</body>
</html>
