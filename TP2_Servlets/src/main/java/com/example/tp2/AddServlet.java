package com.example.tp2;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class AddServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html; charset=UTF-8");
        PrintWriter out = resp.getWriter();
        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head><meta charset=\"utf-8\"><title>Addition</title></head>");
        out.println("<body>");
        out.println("<h1>Addition Servlet</h1>");
        out.println("<form method=\"POST\" action=\"" + req.getRequestURI() + "\">\n");
        out.println("<label>Valeur a: <input type=\"text\" name=\"a\"></label><br>");
        out.println("<label>Valeur b: <input type=\"text\" name=\"b\"></label><br>");
        out.println("<input type=\"submit\" value=\"Ajouter\">\n");
        out.println("</form>");
        out.println("</body>");
        out.println("</html>");
        out.flush();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html; charset=UTF-8");
        PrintWriter out = resp.getWriter();

        String aStr = req.getParameter("a");
        String bStr = req.getParameter("b");
        Double result = null;
        String message = null;

        try {
            double a = (aStr == null || aStr.trim().isEmpty()) ? 0.0 : Double.parseDouble(aStr.trim());
            double b = (bStr == null || bStr.trim().isEmpty()) ? 0.0 : Double.parseDouble(bStr.trim());
            result = a + b;
        } catch (NumberFormatException e) {
            message = "Valeurs non valides. Veuillez entrer des nombres.";
        }

        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head><meta charset=\"utf-8\"><title>Addition</title></head>");
        out.println("<body>");
        out.println("<h1>Addition Result</h1>");
        if (message != null) {
            out.println("<p style=\"color:red\">" + escapeHtml(message) + "</p>");
        } else {
            out.println("<p>Résultat: " + result + "</p>");
        }

        // show the form again
        out.println("<form method=\"POST\" action=\"" + req.getRequestURI() + "\">\n");
        out.println("<label>Valeur a: <input type=\"text\" name=\"a\" value=\"" + (aStr == null ? "" : escapeHtml(aStr)) + "\"></label><br>");
        out.println("<label>Valeur b: <input type=\"text\" name=\"b\" value=\"" + (bStr == null ? "" : escapeHtml(bStr)) + "\"></label><br>");
        out.println("<input type=\"submit\" value=\"Ajouter\">\n");
        out.println("</form>");

        out.println("</body>");
        out.println("</html>");
        out.flush();
    }

    private String escapeHtml(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
    }
}