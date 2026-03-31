<%-- 
    Document   : index
    Created on : 18/03/2026, 8:47:35 p. m.
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tienda La Esquina - Login</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body, html {
            height: 100%;
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
        }

        /* Contenedor principal */
        .container {
            display: flex;
            flex-direction: row;
            height: 100vh;
        }

        /* Panel izquierdo: imagen */
        .left {
            flex: 3;
            background: url('imagenes/tienda.jpg') no-repeat center center;
            background-size: cover;
        }

        /* Panel derecho: login */
        .right {
            flex: 2;
            display: flex;
            align-items: stretch; /* Ocupa todo verticalmente */
            background-color: #f4f4f4;
        }

        /* Caja de login ocupa todo el panel derecho */
        .login-box {
            flex: 1; /* ocupa todo el espacio horizontal y vertical */
            background-color: #ffffff;
            padding: 40px 30px; /* solo padding interno para el contenido */
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        /* Título y subtítulo */
        .login-box h2 {
            font-weight: 600;
            color: #2c3e50;
            font-size: 26px;
            margin-bottom: 10px;
            text-align: center;
        }

        .login-box p {
            font-size: 14px;
            color: #7f8c8d;
            margin-bottom: 30px;
            text-align: center;
        }

        /* Inputs */
        .login-box label {
            font-size: 14px;
            color: #34495e;
            display: block;
            margin-bottom: 5px;
        }

        .login-box input {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
            transition: border-color 0.3s;
        }

        .login-box input:focus {
            border-color: #3498db;
            outline: none;
        }

        /* Botón */
        .login-box button {
            width: 100%;
            padding: 12px;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .login-box button:hover {
            background-color: #2980b9;
        }

        /* Link de contraseña */
        .login-box .link {
            font-size: 12px;
            color: #7f8c8d;
            text-align: right;
            display: block;
            margin-bottom: 20px;
            cursor: pointer;
        }

        /* Mensaje de error */
        .login-box .error-msg {
            color: #e74c3c;
            font-size: 13px;
            margin-bottom: 15px;
            display: none;
        }

        /* Responsive */
        @media(max-width: 768px) {
            .container {
                flex-direction: column;
            }

            .left, .right {
                width: 100%;
                flex: none;
                height: 50vh;
            }

            .login-box {
                padding: 30px 20px;
            }
        }

        @media(max-width: 480px) {
            .login-box h2 {
                font-size: 22px;
            }

            .login-box p {
                font-size: 13px;
            }
        }

    </style>
</head>
<body>
    <div class="container">
        <!-- IZQUIERDA: imagen -->
        <div class="left"></div>

        <!-- DERECHA: login -->
        <div class="right">
            <div class="login-box">
                <h2>Tienda "La Esquina"</h2>
                <p>Los mejores productos alimenticios</p>

                <%
    String error = request.getParameter("error");
    if(error != null){
%>
    <div class="error-msg" style="display:block;">
        Usuario o contraseña incorrectos
    </div>
<%
    }
%>

                <form action="LoginServlet" method="post">

    <label>Usuario:</label>
    <input type="text" name="user" placeholder="Escribe tu nombre de usuario" required>

    <label>Contraseña:</label>
    <input type="password" name="pass" placeholder="Escribe tu contraseña" required>

    <span class="link" onclick="alert('Función de recuperación no implementada')">
        ¿Olvidó su contraseña?
    </span>

    <button type="submit">INICIAR SESIÓN</button>

</form>
            </div>
        </div>
    </div>

</body>
</html>