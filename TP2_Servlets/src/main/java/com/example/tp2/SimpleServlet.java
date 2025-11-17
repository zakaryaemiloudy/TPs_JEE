package com.example.tp2;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.Servlet;
import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;

public class SimpleServlet implements Servlet {
    private ServletConfig config;

    @Override
    public void init(ServletConfig config) throws ServletException {
        this.config = config;
    }

    @Override
    public ServletConfig getServletConfig() {
        return config;
    }

    @Override
    public void service(ServletRequest req, ServletResponse res) throws ServletException, IOException {
        res.setContentType("text/html; charset=UTF-8");
        PrintWriter out = res.getWriter();
        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head><meta charset=\"utf-8\"><title>SimpleServlet</title></head>");
        out.println("<body>");
        out.println("<h1>SimpleServlet</h1>");
        out.println("<p>Ceci est une servlet qui implémente directement jakarta.servlet.Servlet.</p>");
        out.println("</body>");
        out.println("</html>");
        out.flush();
    }

    @Override
    public String getServletInfo() {
        return "SimpleServlet - example implementation of jakarta.servlet.Servlet";
    }

    @Override
    public void destroy() {
        // nothing to cleanup
    }
}