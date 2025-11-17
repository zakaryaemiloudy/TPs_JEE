package com.example.tp2;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.ServletContext;

public class ContextServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html; charset=UTF-8");
        PrintWriter out = resp.getWriter();

        ServletContext ctx = getServletContext();
        String webmaster = ctx.getInitParameter("webmaster");
        String email = ctx.getInitParameter("email");

        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head><meta charset=\"utf-8\"><title>Context Parameters</title></head>");
        out.println("<body>");
        out.println("<h1>Context Parameters</h1>");
        out.println("<ul>");
        out.printf("<li>webmaster: %s</li>%n", webmaster == null ? "(non défini)" : escapeHtml(webmaster));
        out.printf("<li>email: %s</li>%n", email == null ? "(non défini)" : escapeHtml(email));
        out.println("</ul>");
        out.println("</body>");
        out.println("</html>");
        out.flush();
    }

    // Minimal HTML escaping to avoid accidental markup issues
    private String escapeHtml(String s) {
        if (s == null) return null;
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
    }
}