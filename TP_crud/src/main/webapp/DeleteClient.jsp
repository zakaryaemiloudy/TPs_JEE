<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Confirm Delete</title>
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

<%
    String url_db = "jdbc:mysql://localhost:3306/crud_tp";
    String user_db = "root";
    String pwd_db = "kali";
    String client = request.getParameter("idClient");
    int clientId = Integer.parseInt(client);
    String clientName = ""; 
    
    try {
        Class.forName("org.mariadb.jdbc.Driver");
        Connection conn1 = DriverManager.getConnection(url_db, user_db, pwd_db);
        PreparedStatement ps1 = conn1.prepareStatement("SELECT * FROM client where idClient = ?");
        ps1.setInt(1, clientId);
        ResultSet rs = ps1.executeQuery();
        
        while (rs.next()) {
            clientName = rs.getString("nom");
        }
        
    } catch(Exception e) {
        out.print("<p>"+ e.getMessage()+"</p>");
    }
    
    if ("POST".equals(request.getMethod())) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(url_db, user_db, pwd_db);
            PreparedStatement ps = conn.prepareStatement("DELETE FROM client where idClient = ?");
            ps.setInt(1, clientId);
            int n = ps.executeUpdate();
            if (n > 0) {
                response.sendRedirect("Dashbord.jsp");
                return;
            }
        } catch(Exception e) {
            out.print("<p>"+ e.getMessage()+"</p>");
        }
    }
%>

<div class="container">
    <div class="header">
        Are you sure you want to delete <%= clientName %>?
    </div>
    <div class="content">
        <form method="POST">
            <div class="button-group">
                <a href="Dashbord.jsp" class="button button-cancel">Annuler</a>
                <button type="submit" class="button button-danger">Supprimer</button>
            </div>
        </form>
    </div>
</div>:::
 
</body>
</html>
