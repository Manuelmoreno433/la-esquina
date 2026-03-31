<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="conexion.Conexion"%>

<!DOCTYPE html>
<html>
<head>
    <title>Productos</title>
</head>
<body>

<form action="producto" method="post">
    <input type="hidden" name="accion" value="agregar">

    Código: <input type="text" name="codigo_barras" required>
    Nombre: <input type="text" name="nombre" required>
    Precio: <input type="number" name="precio" required>
    Stock: <input type="number" name="stock" required>

    <button>Guardar</button>
</form>

<hr>

<table border="1">
<tr>
    <th>ID</th>
    <th>Nombre</th>
    <th>Precio</th>
    <th>Acciones</th>
</tr>

<%
Connection cn = Conexion.getConexion();
Statement st = cn.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM productos");

while(rs.next()){
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("nombre") %></td>
    <td><%= rs.getDouble("precio") %></td>

    <td>
        <form action="producto" method="post" style="display:inline;">
            <input type="hidden" name="accion" value="eliminar">
            <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
            <button>Eliminar</button>
        </form>
    </td>
</tr>

<% } %>

</table>

</body>
</html>