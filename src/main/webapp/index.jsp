<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Inventario Cabuyas JD</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f0f4f8;
            margin: 0;
            padding: 0;
        }
        header {
            background: #2a5298;
            color: #fff;
            padding: 20px;
            text-align: center;
        }
        form {
            background: #fff;
            max-width: 500px;
            margin: 40px auto;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0px 2px 6px rgba(0,0,0,0.2);
        }
        form h2 {
            margin-bottom: 20px;
            color: #2a5298;
        }
        label {
            display: block;
            margin-top: 10px;
            font-weight: bold;
        }
        input, select {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border-radius: 4px;
            border: 1px solid #ccc;
        }
        button {
            margin-top: 20px;
            padding: 10px;
            background: #2a5298;
            color: #fff;
            border: none;
            border-radius: 4px;
            font-weight: bold;
            cursor: pointer;
        }
        button:hover {
            background: #1e3c72;
        }
        .nav {
            text-align: center;
            margin-top: 20px;
        }
        .nav a {
            margin: 0 10px;
            text-decoration: none;
            color: #2a5298;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <header>
        <h1>Inventario Cabuyas JD</h1>
        <p>Registro de productos</p>
    </header>

    <form action="CabuyasServlet" method="post">
        <h2>Agregar Producto</h2>
        <label for="name">Nombre del producto:</label>
        <input type="text" id="name" name="name" required>

        <label for="quantity">Cantidad:</label>
        <input type="number" id="quantity" name="quantity" required>

        <label for="category">Categoría:</label>
        <select id="category" name="category">
            <option value="Alimentos">Alimentos</option>
            <option value="Bebidas">Bebidas</option>
            <option value="Electrónicos">Electrónicos</option>
            <option value="Otros">Otros</option>
        </select>

        <button type="submit">Guardar</button>
    </form>

    <div class="nav">
        <a href="list.jsp">Ver productos registrados</a>
    </div>
</body>
</html>
