import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Enumeration;


@WebServlet("/InfoServlet")
public class InfoServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// Set content type and encoding before obtaining the writer
		response.setContentType("text/html;charset=UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		PrintWriter out = response.getWriter();
		
		out.println("<!DOCTYPE html>\r\n"
				+ "<html>\r\n"
				+ "<head>\r\n"
				+ "<meta charset=\"UTF-8\">\r\n"
				+ "<title>Insert title here</title>\r\n"
				+ "</head>\r\n"
				+ "<body>");
		
		out.println("<p>Type mime de la requête : " + request.getContentType() + "</p>");
		out.println("<p>Protocole de la requête : " + request.getProtocol() + "</p>");
		out.println("<p>Adresse IP du client : " + request.getRemoteAddr() + "</p>");
		
		out.println("<p>Nom du client : " + request.getRemoteHost() + "</p>");
		out.println("<p>Nom du serveur qui a reçu la requête : " + request.getServerName() + "</p>");
		out.println("<p>Port du serveur qui a reçu la requête : " + request.getServerPort() + "</p>");
		
		out.println("<p>Scheme : " + request.getScheme() + "</p>");
		out.println("<p>Liste des paramètres :</p>");
		out.println("<ul>");
		
		Enumeration<String> params = request.getParameterNames();
		
		while (params.hasMoreElements()) {
			String param = params.nextElement();
			String paramV = request.getParameter(param);
			out.println("<li>parametre : " + param + " | valeur : " + paramV + "</li>");
		}
		
		out.println("</ul>");
		
		out.println("</body>\r\n"
				+ "</html>");
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}

}