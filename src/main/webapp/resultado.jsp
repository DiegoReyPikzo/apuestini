<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String estado = request.getParameter("estado"); // "ganador" o "perdedor"
    String numero = request.getParameter("numero");
    boolean esGanador = "ganador".equals(estado);
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Resultado</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: <%= esGanador ? "#eafaf1" : "#fdecea" %>;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .card {
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            text-align: center;
            width: 320px;
        }
        h1 {
            color: <%= esGanador ? "#27ae60" : "#c0392b" %>;
            margin-top: 0;
        }
        a {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 24px;
            background: #e67e22;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }
        a:hover { background: #d35400; }
    </style>
</head>
<body>
<div class="card">
    <% if (esGanador) { %>
        <h1>🎉 ¡Ganaste!</h1>
        <p>Salió el número <strong><%= numero %></strong>. ¡Felicidades!</p>
    <% } else { %>
        <h1>😢 Perdiste</h1>
        <p>Salió el número <strong><%= numero %></strong>. ¡Suerte para la próxima!</p>
    <% } %>

    <a href="${pageContext.request.contextPath}/index.jsp">Volver a jugar</a>
</div>
</body>
</html>
