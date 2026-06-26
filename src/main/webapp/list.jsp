<%@page import="com.mycompany.cabuyasjd_web.productdao"%>
<%@ page import="java.util.List" %>
<%@ page import="com.mycompany.cabuyasjd_web.Product" %>
<%@ page import="com.mycompany.cabuyasjd_web.productdao" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Listado de Productos</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f4f8; }
        h1 { text-align: center; color: #2a5298; }
        table { margin: 20px auto; border-collapse: collapse; width: 80%; }
        th, td { border: 1px solid #ccc; padding: 10px; text-align: center; }
        th { background: #2a5298; color: #fff; }
        tr:nth-child(even) { background: #f9f9f9; }
        a { text-decoration: none; color: #2a5298; font-weight: bold; }
    </style>
</head>
<body>
    <h1>Inventario Cabuyas JD</h1>

    <%
        productdao dao = new productdao();
        List<Product> productos = dao.findAll();
    %>

    <table>
        <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>Cantidad</th>
            <th>Categoría</th>
        </tr>
        <%
            for (Product p : productos) {
        %>
        <tr>
            <td><%= p.getId() %></td>
            <td><%= p.getName() %></td>
            <td><%= p.getQuantity() %></td>
            <td><%= p.getCategory() %></td>
        </tr>
        <%
            }
        %>
    </table>

    <div style="text-align:center; margin-top:20px;">
        <a href="index.jsp">Agregar nuevo producto</a>
    </div>
</body>
</html>
