<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*, java.util.*, getstionDesUtilisateur.Client" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>
<style>
  body {
    font-family: sans-serif;
    background-color: #f4f4f4;
    margin: 20px;
  }
  .container {
    width: 80%;
    margin: auto;
    background: white;
    padding: 20px;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
  }
  .header {
    background-color: #007bff;
    color: white;
    padding: 10px;
    font-size: 1.2em;
    margin-bottom: 15px;
  }
  .form-group {
    margin-bottom: 15px;
  }
  .form-control {
    padding: 8px;
    border: 1px solid #ccc;
    width: 200px;
  }
  .btn {
    padding: 8px 12px;
    border: none;
    cursor: pointer;
    color: white;
    text-decoration: none;
    display: inline-block;
  }
  .btn-primary {
    background-color: #007bff;
  }
  .btn-warning {
    background-color: #ffc107;
  }
  .btn-success {
    background-color: #28a745;
  }
  .btn-danger {
    background-color: #dc3545;
  }
  table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 15px;
  }
  th, td {
    border: 1px solid #ddd;
    padding: 8px;
    text-align: center;
  }
  th {
    background-color: #e9e9e9;
  }
  .text-center {
    text-align: center;
  }
</style>
</head>
<body>

<%
	String moteCle = request.getParameter("motCle")	;
	if(moteCle == null){moteCle="";}

	String url_db =  "jdbc:mysql://localhost:3306/crud_tp";
	String user_db = "root";
	String pwd_db = "kali";
	List<Client> clients = new ArrayList<Client>();
	
	
	try{
		Class.forName("org.mariadb.jdbc.Driver");
		Connection conn = DriverManager.getConnection(url_db, user_db,pwd_db);
		
		PreparedStatement ps = conn.prepareStatement("select * from client where nom like ?");
		ps.setString(1,"%"+moteCle+ "%");
		ResultSet rs = ps.executeQuery();
		
		while(rs.next()){
			Client c = new Client();
			c.setIdClient(rs.getInt("idClient"));
			c.setNom(rs.getString("nom"));
			c.setPrenom(rs.getString("prenom"));
			c.setAge(rs.getInt("age"));
			clients.add(c);
		}
		
		
		
		
		
	}catch(Exception e){
		out.println("<p>"+e.getMessage()+" </P>");
		
	}

%>
  
<div class="container">

 <div>

    <div class="header">
      Liste des Clients
    </div>

    <div class="card-body">
    

      <form class="form-group" method="get" action="clients.do">
        <div>
          <label for="client">Client :</label>
        </div>

        <div>
          <input type="text" name="motCle" id="client" class="form-control" placeholder="Nom du client" value="<%= moteCle %>">
        </div>

        <div>
          <button type="submit" class="btn btn-primary">Chercher</button>
        </div>
        <div>
          <a class="btn btn-warning" href="AddClient.jsp">Nouveau Client</a>
        </div>
      </form>
      <table>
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
        <%
        
          if (clients.isEmpty()) {
        %>
            <tr>
              <td colspan="5" class="text-center">Aucun client trouvé.</td>
            </tr>
        <%
          } else {
        	  int id = 1;
            for (Client c : clients) {
         %>
            <tr>
              <td><%= id %></td>
              <td><%= c.getNom() %></td>
              <td><%= c.getPrenom() %></td>
              <td><%= c.getAge() %></td>
              <td>
              
                <a class="btn btn-success"  href="EditClient.jsp?idClient=<%=c.getIdClient()%>">Éditer</a>
                <a class="btn btn-danger" href="DeleteClient.jsp?idClient=<%=c.getIdClient()%>">Supprimer</a>
              </td>
            </tr>
        <%
         id++;
            }
          }
        %>
        </tbody>
      </table>
    </div>
  </div>
</div>

</body>
</html>
