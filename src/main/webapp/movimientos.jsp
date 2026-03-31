<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="conexion.Conexion"%>

<%
Connection cn = Conexion.getConexion();

// 🔹 CONSULTA MOVIMIENTOS
PreparedStatement ps = cn.prepareStatement(
    "SELECT * FROM movimientos_caja ORDER BY fecha DESC"
);
ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<title>Movimientos - La Esquina</title>

<style>
body{
    font-family:'Segoe UI';
    background:#f4f6f9;
    margin:0;
}

.header{
    background:#2c3e50;
    color:white;
    padding:15px;
    display:flex;
    justify-content:space-between;
}

.container{
    padding:20px;
}

.card{
    background:white;
    border-radius:15px;
    padding:20px;
    margin-bottom:20px;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

input, select{
    padding:10px;
    margin:5px;
    font-size:16px;
}

.btn{
    padding:12px 20px;
    background:#3498db;
    color:white;
    border:none;
    border-radius:8px;
    cursor:pointer;
}

.tabla{
    width:100%;
    border-collapse:collapse;
}

.tabla th{
    background:#34495e;
    color:white;
    padding:10px;
}

.tabla td{
    padding:10px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

.ingreso{ color:green; font-weight:bold; }
.egreso{ color:red; font-weight:bold; }
</style>
</head>

<body>

<div class="header">
    <h2>📊 Movimientos de Caja</h2>
    <a href="ventas.jsp" style="color:white;">⬅ Volver</a>
</div>

<div class="container">

<!-- FORMULARIO -->
<div class="card">

<form action="movimientos" method="post">

    <select name="tipo" required>
        <option value="">Tipo</option>
        <option value="ingreso">Ingreso</option>
        <option value="egreso">Egreso</option>
    </select>

    <input type="text" name="descripcion" placeholder="Descripción" required>

    <input type="number" step="0.01" name="monto" placeholder="Monto" required>

    <button class="btn">Registrar</button>

</form>

</div>

<!-- TABLA -->
<div class="card">

<table class="tabla">

<tr>
<th>Tipo</th>
<th>Descripción</th>
<th>Monto</th>
<th>Fecha</th>
</tr>

<%
while(rs.next()){
    String tipo = rs.getString("tipo");
%>

<tr>
<td class="<%= tipo %>"><%= tipo.toUpperCase() %></td>
<td><%= rs.getString("descripcion") %></td>
<td>$ <%= rs.getDouble("monto") %></td>
<td><%= rs.getTimestamp("fecha") %></td>
</tr>

<% } %>

</table>

</div>

</div>

</body>
</html>
