<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*, getstionDesUtilisateur.Client"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Client</title>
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
   String pwd_db = "kali";
   String P_nom = "";
   String P_prenom = "";
   int P_age = 0;
   int id = Integer.parseInt(request.getParameter("idClient"));
 
   try {
       Class.forName("org.mariadb.jdbc.Driver");
       Connection conn = DriverManager.getConnection(url_db, user_db, pwd_db);
       
       PreparedStatement ps1 = conn.prepareStatement("select * from client where idClient = ?");
       ps1.setInt(1, id);
       ResultSet rs1 = ps1.executeQuery();
       
       if (rs1.next()) {
           P_nom = rs1.getString("nom");
           P_prenom = rs1.getString("prenom");
           P_age = rs1.getInt("age");
       }
       conn.close();
   } catch(Exception e) {
       out.println("<p>"+e.getMessage()+" </P>");
   }
       
   if ("POST".equals(request.getMethod())) {
       try {
           Class.forName("com.mysql.cj.jdbc.Driver");
           Connection conn = DriverManager.getConnection(url_db, user_db, pwd_db);

           String newNom = request.getParameter("nom");
           String newPrenom = request.getParameter("prenom");
           int newAge = Integer.parseInt(request.getParameter("age"));

           PreparedStatement ps = conn.prepareStatement(
               "UPDATE client SET nom=?, prenom=?, age=? WHERE idClient=?"
           );
           ps.setString(1, newNom);
           ps.setString(2, newPrenom);
           ps.setInt(3, newAge);
           ps.setInt(4, id);

           int n = ps.executeUpdate();
           conn.close();

           response.sendRedirect("Dashbord.jsp");
           return;

       } catch (Exception e) {
           out.println("<p style='color: red;'>Erreur mise à jour : " + e.getMessage() + "</p>");
       }
   }
%>

<div class="container">
    <div class="header">
        Mettre à jour les informations du client
    </div>
    <div class="content">
        <form method="POST">
            <div class="form-group">
                <label for="nom">Nom Client :</label>
                <input type="text" id="nom" name="nom" class="form-control" value="<%=P_nom%>">
            </div>

            <div class="form-group">
                <label for="prenom">Prénom Client :</label>
                <input type="text" id="prenom" name="prenom" class="form-control" value="<%=P_prenom%>">
            </div>

            <div class="form-group">
                <label for="age">Âge :</label>
                <input type="text" id="age" name="age" class="form-control" value="<%=P_age%>">
            </div>

            <button type="submit" class="button-primary">Modifier</button>
        </form>
    </div>
</div>

</body>
</html>
