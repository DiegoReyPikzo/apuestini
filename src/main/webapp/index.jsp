<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Juego de la Suerte</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f4f4;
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
        h1 { color: #e67e22; margin-top: 0; }
        button {
            background: #e67e22;
            color: white;
            border: none;
            padding: 12px 28px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            margin-top: 15px;
        }
        button:hover { background: #d35400; }
        .aviso {
            background: #fdf1e0;
            border-left: 4px solid #e67e22;
            padding: 10px 15px;
            margin-top: 20px;
            border-radius: 6px;
            color: #7a4a00;
        }
    </style>
</head>
<body>
<div class="card">
    <h1>🎲 Juego de la Suerte</h1>
    <p>Presiona el botón y prueba tu suerte del 1 al 12.</p>

    <form action="${pageContext.request.contextPath}/apostar" method="post">
        <button type="submit">Apostar</button>
    </form>

    <%-- Este bloque solo se muestra si el Servlet hizo forward con "mensaje" --%>
    <% if (request.getAttribute("mensaje") != null) { %>
        <div class="aviso">
            <strong>${mensaje}</strong>
            <% if (request.getAttribute("numero") != null) { %>
                (salió el número ${numero})
            <% } %>
        </div>
    <% } %>
</div>
</body>
</html>
