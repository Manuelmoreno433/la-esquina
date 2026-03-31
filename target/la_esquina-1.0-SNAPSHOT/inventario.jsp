<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="conexion.Conexion"%>

<%
Connection cn = Conexion.getConexion();

String buscar = request.getParameter("buscar");

PreparedStatement ps;

if (buscar != null && !buscar.isEmpty()) {
    ps = cn.prepareStatement(
        "SELECT * FROM productos WHERE nombre LIKE ? OR codigo_barras LIKE ?"
    );
    ps.setString(1, "%" + buscar + "%");
    ps.setString(2, "%" + buscar + "%");
} else {
    ps = cn.prepareStatement("SELECT * FROM productos");
}

ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<title>Inventario</title>

<style>
body {
    font-family: Arial;
    background:#f4f6f9;
}

h2 {
    text-align:center;
}

.container {
    width:90%;
    margin:auto;
}

form input {
    padding:10px;
    margin:5px;
}

button {
    padding:10px;
    background:#27ae60;
    color:white;
    border:none;
    cursor:pointer;
}

button:hover {
    opacity:0.8;
}

table {
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}

th {
    background:#3498db;
    color:white;
}

td, th {
    padding:10px;
    text-align:center;
    border:1px solid #ddd;
}

.btn-eliminar {
    background:red;
}

.bajo-stock {
    background:#ffe6e6;
    color:red;
    font-weight:bold;
}

.buscador {
    text-align:center;
    margin-bottom:15px;
}
</style>
</head>

<body>

<div class="container">

<h2>📦 Inventario</h2>

<!-- 🔍 BUSCADOR -->
<div class="buscador">
<form method="get">
    <input type="text" name="buscar" placeholder="🔍 Buscar por nombre o código"
           style="padding:10px; width:250px; font-size:16px;">
    <button>Buscar</button>
</form>
</div>

<!-- ➕ AGREGAR -->
<form action="<%= request.getContextPath() %>/inventario" method="post">
    <input type="text" name="nombre" placeholder="Nombre" required>
    <input type="text" name="codigo" placeholder="Código" required>
    <input type="number" name="precio" placeholder="Precio" required>
    <input type="number" name="stock" placeholder="Stock" required>
    <button name="accion" value="agregar">Agregar</button>
</form>

<!-- 📋 TABLA -->
<table>
<tr>
<th>ID</th>
<th>Nombre</th>
<th>Código</th>
<th>Precio</th>
<th>Stock</th>
<th>Acciones</th>
</tr>

<%
while(rs.next()){

    int stock = rs.getInt("stock");
    String clase = (stock < 5) ? "bajo-stock" : "";
%>

<tr class="<%= clase %>">
<form action="<%= request.getContextPath() %>/inventario" method="post">

<td><%= rs.getInt("id") %></td>

<td>
<input type="text" name="nombre" value="<%= rs.getString("nombre") %>">
</td>

<td>
<input type="text" name="codigo" value="<%= rs.getString("codigo_barras") %>">
</td>

<td>
<input type="number" name="precio" value="<%= rs.getDouble("precio") %>">
</td>

<td>
<input type="number" name="stock" value="<%= stock %>">
</td>

<td>
<input type="hidden" name="id" value="<%= rs.getInt("id") %>">

<button name="accion" value="editar">Editar</button>

<button class="btn-eliminar" name="accion" value="eliminar">
Eliminar
</button>
</td>

</form>
</tr>

<% } %>

</table>

<br>
<a href="ventas.jsp">⬅ Volver a ventas</a>

</div>

</body>
</html>