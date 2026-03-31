<%
response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader ("Expires", 0);
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>

<%
List<Map<String,Object>> carrito = (List<Map<String,Object>>) session.getAttribute("carrito_ticket");

double total = 0;
%>

<!DOCTYPE html>
<html>
<head>
<title>Ticket</title>

<style>
body{
    font-family:monospace;
    text-align:center;
}

.ticket{
    width:300px;
    margin:auto;
}

.line{
    border-top:1px dashed black;
    margin:10px 0;
}
</style>
</head>

<body onload="window.print()">

<div class="ticket">

<h3>🛒 LA ESQUINA</h3>
<p>Fecha: <%= new Date() %></p>

<div class="line"></div>

<%
if(carrito != null){
    for(Map item : carrito){

        String nombre = item.get("nombre").toString();
        int cantidad = (int)item.get("cantidad");
        double precio = Double.parseDouble(item.get("precio").toString());
        double sub = cantidad * precio;

        total += sub;
%>

<p><%= nombre %></p>
<p><%= cantidad %> x $<%= precio %> = $<%= sub %></p>

<% }} %>

<div class="line"></div>

<h3>TOTAL: $ <%= total %></h3>

<p>¡Gracias por su compra!</p>

</div>

<script>
setTimeout(() => {
    window.location.href = "ventas.jsp";
}, 3000); // 3 segundos
</script>

</body>
</html>
