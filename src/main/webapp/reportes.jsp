<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="conexion.Conexion"%>

<%
Connection cn = Conexion.getConexion();

String desde = request.getParameter("desde");
String hasta = request.getParameter("hasta");

PreparedStatement ps;

if(desde != null && hasta != null){
    ps = cn.prepareStatement(
        "SELECT * FROM ventas WHERE DATE(fecha) BETWEEN ? AND ?"
    );
    ps.setString(1, desde);
    ps.setString(2, hasta);
}else{
    ps = cn.prepareStatement("SELECT * FROM ventas");
}

ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<title>Reportes</title>
</head>

<body>

<h2>📊 Reporte de Ventas</h2>

<form>
Desde: <input type="date" name="desde">
Hasta: <input type="date" name="hasta">
<button>Filtrar</button>
</form>

<table border="1">
<tr>
<th>ID</th>
<th>Fecha</th>
<th>Total</th>
</tr>

<%
while(rs.next()){
%>

<tr>
<td><%= rs.getInt("id") %></td>
<td><%= rs.getTimestamp("fecha") %></td>
<td>$ <%= rs.getDouble("total") %></td>
</tr>

<% } %>

</table>

</body>
</html>
