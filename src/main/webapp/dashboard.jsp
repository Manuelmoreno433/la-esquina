<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="conexion.Conexion"%>

<%
Connection cn = Conexion.getConexion();

// 🟢 Ventas del día
PreparedStatement psVentas = cn.prepareStatement(
    "SELECT IFNULL(SUM(total),0) FROM ventas WHERE DATE(fecha)=CURDATE()"
);
ResultSet rsVentas = psVentas.executeQuery();
double ventas = 0;
if(rsVentas.next()) ventas = rsVentas.getDouble(1);

// 🔴 Egresos
PreparedStatement psEgresos = cn.prepareStatement(
    "SELECT IFNULL(SUM(monto),0) FROM movimientos_caja WHERE tipo='egreso' AND DATE(fecha)=CURDATE()"
);
ResultSet rsEgresos = psEgresos.executeQuery();
double egresos = 0;
if(rsEgresos.next()) egresos = rsEgresos.getDouble(1);

// 🟡 Caja
PreparedStatement psCaja = cn.prepareStatement(
    "SELECT monto_inicial FROM caja WHERE fecha_fin IS NULL LIMIT 1"
);
ResultSet rsCaja = psCaja.executeQuery();
double caja = 0;
if(rsCaja.next()) caja = rsCaja.getDouble(1);

// 💰 Total real
double totalCaja = caja + ventas - egresos;

// 📦 Productos
PreparedStatement psProd = cn.prepareStatement(
    "SELECT COUNT(*) FROM productos"
);
ResultSet rsProd = psProd.executeQuery();
int productos = 0;
if(rsProd.next()) productos = rsProd.getInt(1);

// ⚠ Bajo stock
PreparedStatement psStock = cn.prepareStatement(
    "SELECT COUNT(*) FROM productos WHERE stock < 5"
);
ResultSet rsStock = psStock.executeQuery();
int bajoStock = 0;
if(rsStock.next()) bajoStock = rsStock.getInt(1);
%>

<!DOCTYPE html>
<html>
<head>
<title>Dashboard - La Esquina</title>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
body{
    font-family:'Segoe UI';
    margin:0;
    background:#f4f6f9;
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

.grid{
    display:grid;
    grid-template-columns: repeat(3, 1fr);
    gap:20px;
}

.card{
    background:white;
    padding:20px;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
    text-align:center;
}

.valor{
    font-size:28px;
    font-weight:bold;
}

.ventas{ border-left:5px solid #27ae60; }
.egresos{ border-left:5px solid #e74c3c; }
.caja{ border-left:5px solid #3498db; }
.productos{ border-left:5px solid #9b59b6; }
.stock{ border-left:5px solid #f39c12; }

.nav{
    margin-top:20px;
}

.nav button{
    padding:10px 15px;
    margin-right:10px;
    border:none;
    border-radius:8px;
    background:#3498db;
    color:white;
    cursor:pointer;
}
</style>
</head>

<body>

<div class="header">
    <h2>📊 Dashboard</h2>
    <a href="ventas.jsp" style="color:white;">⬅ Volver</a>
</div>

<div class="container">

<div class="grid">

<div class="card ventas">
    <h3>Ventas del día</h3>
    <div class="valor">$ <%= ventas %></div>
</div>

<div class="card egresos">
    <h3>Egresos</h3>
    <div class="valor">$ <%= egresos %></div>
</div>

<div class="card caja">
    <h3>Total en caja</h3>
    <div class="valor">$ <%= totalCaja %></div>
</div>

<div class="card productos">
    <h3>Productos</h3>
    <div class="valor"><%= productos %></div>
</div>

<div class="card stock">
    <h3>Bajo stock</h3>
    <div class="valor"><%= bajoStock %></div>
</div>

</div>

<!-- 🔥 GRÁFICA -->
<h3 style="margin-top:30px;">📊 Ventas vs Egresos</h3>
<canvas id="grafica"></canvas>

<div class="nav">
    <a href="ventas.jsp"><button>Ventas</button></a>
    <a href="inventario.jsp"><button>Inventario</button></a>
    <a href="caja.jsp"><button>Caja</button></a>
    <a href="movimientos.jsp"><button>Movimientos</button></a>
</div>

</div>

<script>
const ctx = document.getElementById('grafica');

new Chart(ctx, {
    type: 'bar',
    data: {
        labels: ['Ventas', 'Egresos'],
        datasets: [{
            label: 'Dinero',
            data: [<%= ventas %>, <%= egresos %>],
            borderWidth: 1
        }]
    }
});
</script>

</body>
</html>