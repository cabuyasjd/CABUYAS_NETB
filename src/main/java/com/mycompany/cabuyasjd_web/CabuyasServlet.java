package com.mycompany.cabuyasjd_web;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

// Importa las clases correctas

@WebServlet("/CabuyasServlet")
public class CabuyasServlet extends HttpServlet {

    // Inicializa correctamente el DAO
    private final productdao productdao = new productdao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        response.setContentType("text/html;charset=UTF-8");

        // Recibe los parámetros del formulario
        String name = request.getParameter("name");
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        String category = request.getParameter("category");

        // Crea el objeto producto
        Product p = new Product(name, quantity, category);

        // Inserta en la base de datos
        productdao.insert(p);

        // Respuesta al navegador
        try (PrintWriter out = response.getWriter()) {
            out.println("<h2>Producto guardado correctamente</h2>");
            out.println("<a href='index.jsp'>Volver</a>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.println("<h2>Hola desde GET</h2>");
        }
    }
}
