<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="conexion.Conexion"%>

<%
Connection cn = Conexion.getConexion();

// 🔹 Caja actual
PreparedStatement psCaja = cn.prepareStatement(
    "SELECT * FROM caja ORDER BY id DESC LIMIT 1"
);
ResultSet rsCaja = psCaja.executeQuery();

boolean abierta = false;
double montoInicial = 0;
Timestamp inicio = null;

if(rsCaja.next()){
    if(rsCaja.getTimestamp("fecha_fin") == null){
        abierta = true;
        montoInicial = rsCaja.getDouble("monto_inicial");
        inicio = rsCaja.getTimestamp("fecha_inicio");
    }
}

// 🔹 Ventas del día
PreparedStatement psVentas = cn.prepareStatement(
    "SELECT IFNULL(SUM(total),0) AS totalVentas FROM ventas WHERE DATE(fecha)=CURDATE()"
);
ResultSet rsVentas = psVentas.executeQuery();

double totalVentas = 0;
if(rsVentas.next()){
    totalVentas = rsVentas.getDouble("totalVentas");
}

// 🔹 Egresos del día
PreparedStatement psEgresos = cn.prepareStatement(
    "SELECT IFNULL(SUM(monto),0) AS totalEgresos FROM movimientos_caja WHERE tipo='egreso' AND DATE(fecha)=CURDATE()"
);
ResultSet rsEgresos = psEgresos.executeQuery();

double totalEgresos = 0;
if(rsEgresos.next()){
    totalEgresos = rsEgresos.getDouble("totalEgresos");
}

// 🔹 TOTAL EN CAJA
double totalCaja = montoInicial + totalVentas - totalEgresos;
%>

<!DOCTYPE html>
<html>
<head>
<title>Caja - La Esquina</title>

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

.estado{
    font-size:22px;
    font-weight:bold;
}

.abierta{ color:green; }
.cerrada{ color:red; }

.info{
    font-size:18px;
    margin-top:8px;
}

.total{
    font-size:24px;
    font-weight:bold;
    margin-top:10px;
}

.btn{
    padding:15px;
    font-size:18px;
    border:none;
    border-radius:10px;
    cursor:pointer;
    width:200px;
}

.abrir{ background:#27ae60; color:white; }
.cerrar{ background:#e74c3c; color:white; }

input{
    padding:10px;
    font-size:16px;
}
</style>
</head>

<body>

<div class="header">
    <h2>💰 Caja en Tiempo Real</h2>
    <a href="ventas.jsp" style="color:white;">⬅ Volver</a>
</div>

<div class="container">

<!-- ESTADO -->
<div class="card">
    <div class="estado <%= abierta ? "abierta" : "cerrada" %>">
        Estado: <%= abierta ? "CAJA ABIERTA" : "CAJA CERRADA" %>
    </div>

    <% if(abierta){ %>
        <div class="info">Monto inicial: $ <%= montoInicial %></div>
        <div class="info">Apertura: <%= inicio %></div>

        <hr>

        <div class="info">Ventas del día: $ <%= totalVentas %></div>
        <div class="info">Egresos: $ <%= totalEgresos %></div>

        <div class="total">
            Total en caja: $ <%= totalCaja %>
        </div>
        <div class="info">
    Diferencia: 
    <span style="color:<%= (totalCaja >= 0 ? "green" : "red") %>;">
        $ <%= totalCaja %>
    </span>
</div>
    <% } %>
</div>

<!-- ACCIONES -->
<div class="card">

<% if(!abierta){ %>

<form action="caja" method="post">
    <input type="hidden" name="accion" value="abrir">

    <input type="number" name="monto" placeholder="Monto inicial" required>
    <br><br>

    <button class="btn abrir">🟢 Abrir Caja</button>
</form>

<% } else { %>

<form action="caja" method="post">
    <input type="hidden" name="accion" value="cerrar">

    <input type="number" step="0.01" name="monto_contado" placeholder="Dinero contado" required>

    <br><br>

    <button class="btn cerrar">🔴 Cerrar Caja</button>
</form>

<% } %>

</div>

</div>

</body>
</html>