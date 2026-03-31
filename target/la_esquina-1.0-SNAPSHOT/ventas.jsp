<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>

<%
    String usuario = (String) session.getAttribute("usuario");
    if(usuario == null){
        response.sendRedirect("index.jsp");
        return;
    }

    List<Map<String,Object>> carrito = (List<Map<String,Object>>) session.getAttribute("carrito");

    if(carrito == null){
        carrito = new ArrayList<>();
        session.setAttribute("carrito", carrito);
    }

    double total = 0;
%>

<!DOCTYPE html>
<html>
<head>
<title>POS - La Esquina</title>

<style>
body {
    font-family: 'Segoe UI';
    margin:0;
    background:#f4f6f9;
}

.container {
    display:flex;
    height:100vh;
}

.left {
    width:80%;
    padding:15px;
    display:flex;
    flex-direction:column;
}

.right {
    width:20%;
    background:#2c3e50;
    padding:10px;
    color:white;
    display:flex;
    flex-direction:column;
}

.top-bar {
    background:#34495e;
    padding:12px;
    color:white;
    display:flex;
    justify-content:space-between;
    align-items:center;
    border-radius:10px;
    font-size:18px;
}

.nav-buttons button {
    padding:10px 15px;
    margin:0 5px;
    font-size:16px;
    font-weight:bold;
    border:none;
    border-radius:8px;
    background:#3498db;
    color:white;
    cursor:pointer;
}

.formulario input {
    padding:12px;
    margin:5px;
    font-size:18px;
}

.tabla-container {
    flex:1;
    overflow-y:auto;
    background:white;
    border-radius:10px;
    margin-top:10px;
}

.tabla {
    width:100%;
    border-collapse:collapse;
}

.tabla thead {
    position:sticky;
    top:0;
    background:#3498db;
    color:white;
}

.tabla th, .tabla td {
    padding:15px;
    text-align:center;
    border-bottom:1px solid #ddd;
    font-size:20px;
}

.btn-eliminar {
    background:red;
    color:white;
    border:none;
    padding:8px 12px;
    cursor:pointer;
    border-radius:6px;
}

.totales {
    display:flex;
    gap:10px;
    margin-top:10px;
}

.box {
    flex:0.3;
    background:white;
    padding:8px;
    border-radius:10px;
    text-align:center;
    font-weight:bold;
    font-size:16px;
}

.btn {
    width:100%;
    padding:16px;
    margin:5px 0;
    background:#27ae60;
    color:white;
    border:none;
    border-radius:10px;
    font-size:17px;
    font-weight:bold;
    cursor:pointer;
}

.display {
    width:90%;
    margin:10px auto;
    padding:12px;
    font-size:22px;
    text-align:right;
    border-radius:10px;
}

.teclado {
    text-align:center;
    margin-top:10px;
}

.teclado button {
    width:30%;
    margin:4px 1%;
    padding:14px;
    font-size:17px;
    background:#34495e;
    color:white;
    border:none;
    border-radius:8px;
}
</style>
</head>

<body>

<div class="container">

<!-- IZQUIERDA -->
<div class="left">

<div class="top-bar">
    <div>Usuario: <b><%= usuario %></b></div>

    <div class="nav-buttons">
        <a href="inventario.jsp"><button>Inventario</button></a>
        <a href="caja.jsp"><button>Caja</button></a>
        <a href="movimientos.jsp"><button>Movimientos</button></a>
        <a href="dashboard.jsp"><button>Dashboard</button></a>
    </div>

    <form action="LogoutServlet" method="post">
        <button style="background:red;color:white;">Salir</button>
    </form>
</div>

<form action="venta" method="post" class="formulario">
    <input type="text" name="codigo" placeholder="Código" autofocus>
    <input type="number" name="cantidad" value="1">
    <button>Agregar</button>
</form>

<div class="tabla-container">
<table class="tabla">
<thead>
<tr>
<th>Producto</th>
<th>Cant</th>
<th>Precio</th>
<th>Subtotal</th>
<th>Acción</th>
</tr>
</thead>

<tbody>

<%
if(carrito != null){
    for(int i=0;i<carrito.size();i++){
        Map<String, Object> item = carrito.get(i);

        String nombre = item.get("nombre").toString();
        int cantidad = (int)item.get("cantidad");
        double precio = Double.parseDouble(item.get("precio").toString());
        double subtotal = cantidad * precio;

        total += subtotal;
%>

<tr>
<td><%= nombre %></td>
<td><%= cantidad %></td>
<td>$<%= precio %></td>
<td>$<%= subtotal %></td>

<td>
<form action="eliminar" method="post">
<input type="hidden" name="index" value="<%= i %>">
<button class="btn-eliminar">X</button>
</form>
</td>
</tr>

<% }} %>

</tbody>
</table>
</div>

<div class="totales">
    <div class="box">Subtotal<br>$ <%= total %></div>

    <div class="box">
        Total<br><span id="total"><%= total %></span>
    </div>

    <div class="box">
        Cambio<br><span id="cambio">$ 0</span>
    </div>
</div>

</div>

<!-- DERECHA -->
<div class="right">

<form action="pago" method="post">
    <input type="hidden" name="metodo" value="efectivo">
    <button class="btn">EFECTIVO</button>
</form>

<form action="pago" method="post">
    <input type="hidden" name="metodo" value="tarjeta">
    <button class="btn">TARJETA</button>
</form>

<form action="pago" method="post">
    <input type="hidden" name="metodo" value="nequi">
    <button class="btn">NEQUI</button>
</form>

<form action="pago" method="post">
    <input type="hidden" name="metodo" value="daviplata">
    <button class="btn">DAVIPLATA</button>
</form>

<form action="pago" method="post" onsubmit="return validarPago()">
    <input type="hidden" name="metodo" value="efectivo">
    <button id="btnFinalizar" class="btn" style="background:#e67e22;" disabled>
        FINALIZAR VENTA
    </button>
</form>

<input type="text" id="pantalla" class="display" placeholder="0" onkeyup="calcularCambio()">

<div class="teclado">
<button onclick="agregar('7')">7</button>
<button onclick="agregar('8')">8</button>
<button onclick="agregar('9')">9</button>

<button onclick="agregar('4')">4</button>
<button onclick="agregar('5')">5</button>
<button onclick="agregar('6')">6</button>

<button onclick="agregar('1')">1</button>
<button onclick="agregar('2')">2</button>
<button onclick="agregar('3')">3</button>

<button onclick="agregar('0')">0</button>
<button onclick="borrar()">←</button>
<button onclick="limpiar()">C</button>
</div>

<audio id="okSound">
    <source src="https://www.soundjay.com/buttons/sounds/button-3.mp3" type="audio/mpeg">
</audio>

</div>

</div>

<script>
function formatearDinero(valor){
    return "$ " + valor.toLocaleString("es-CO");
}

function agregar(v){
    let p = document.getElementById("pantalla");
    p.value += v;
    calcularCambio();
}

function borrar(){
    let p = document.getElementById("pantalla");
    p.value = p.value.slice(0,-1);
    calcularCambio();
}

function limpiar(){
    let p = document.getElementById("pantalla");
    p.value="";
    calcularCambio();
}

function calcularCambio(){
    let total = parseFloat(document.getElementById("total").textContent) || 0;
    let pago = parseFloat(document.getElementById("pantalla").value) || 0;

    let diferencia = pago - total;

    let cambioHTML = document.getElementById("cambio");
    let boton = document.getElementById("btnFinalizar");

    if(pago === 0){
        cambioHTML.textContent = "$ 0";
        cambioHTML.style.color = "black";
        boton.disabled = true;
        return;
    }

    if(diferencia < 0){
        cambioHTML.textContent = "Falta: " + formatearDinero(Math.abs(diferencia));
        cambioHTML.style.color = "red";
        boton.disabled = true;
    }
    else if(diferencia === 0){
        cambioHTML.textContent = "PAGO EXACTO";
        cambioHTML.style.color = "#3498db";
        boton.disabled = false;
        document.getElementById("okSound").play();
    }
    else{
        cambioHTML.textContent = "Cambio: " + formatearDinero(diferencia);
        cambioHTML.style.color = "lime";
        boton.disabled = false;
        document.getElementById("okSound").play();
    }
}

function validarPago(){
    let boton = document.getElementById("btnFinalizar");

    if(boton.disabled){
        alert("⚠️ Pago incompleto");
        return false;
    }

    alert("✅ Venta finalizada correctamente");
    return true;
}
</script>

</body>
</html>