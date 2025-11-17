<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Client</title>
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
</style>
</head>
<body>

<%
    String url_db = "jdbc:mysql://localhost:3306/crud_tp";
    String user_db = "root";
    String pwd_db ="kali";
    
    if ("POST".equals(request.getMethod())) {
        try {
            Class.forName("org.mariadb.jdbc.Driver");
            Connection conn = DriverManager.getConnection(url_db, user_db, pwd_db);
            
            String nom = request.getParameter("nom");
            String prenom = request.getParameter("prenom");
            int age = Integer.parseInt(request.getParameter("age"));

            PreparedStatement ps = conn.prepareStatement("insert into client (nom, prenom, age) values(?,?,?) ");
            ps.setString(1, nom);
            ps.setString(2, prenom);
            ps.setInt(3, age);
            int n = ps.executeUpdate();
            response.sendRedirect("Dashbord.jsp");
            return;
        } catch (Exception e) {
            out.println ("<p>"+ e.getMessage()+"</p>");
        }
    }
%>

<div class="container">
    <div class="header">
       Ajouter les informations du client
    </div>
    <div class="content">
<form  method="POST" >
            <div class="form-group">
                <label for="nom">Nom Client :</label>
                <input type="text" id="nom" name="nom" class="form-control">
            </div>

            <div class="form-group">
                <label for="prenom">Prénom Client :</label>
                <input type="text" id="prenom" name="prenom" class="form-control">
            </div>

            <div class="form-group">
                <label for="age">Âge :</label>
                <input type="text" id="age" name="age" class="form-control">
            </div>

            <button type="submit" class="button-primary">Ajouter</button>
        </form>
    </div>
</div>

</body>
</html>
