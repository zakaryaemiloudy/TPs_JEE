

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import Beans.Etudiant;


@WebServlet("/TraitementServlet")
public class TraitementServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	
	
	

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		
		String nom = request.getParameter("nom");
		String prenom = request.getParameter("prenom");
		int note;

		Etudiant etu = (Etudiant) request.getAttribute("etu");
		
		note = (int) (Math.random()*20);
		
		etu.setNom(nom);
		etu.setPrenom(prenom);
		etu.setNote(note);
		
		   request.getRequestDispatcher("reponse.jsp").forward(request, response);

		
		
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}

}
