package com.practica.juego;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Random;

/**
 * Servlet que recibe el POST del botón "Apostar", genera un número
 * aleatorio del 1 al 12 y decide qué hacer según el resultado:
 *
 *  - 7 o 12  -> sendRedirect a /resultado (ganador)
 *  - 3 o 10  -> sendRedirect a /resultado (perdedor)
 *  - Cualquier otro -> forward a index.jsp con mensaje "Vuelve a intentar"
 */
@WebServlet(name = "ApostarServlet", urlPatterns = {"/apostar"})
public class ApostarServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Genera un entero aleatorio entre 1 y 12 (inclusive)
        int numero = new Random().nextInt(12) + 1;
        // Alternativa equivalente:
        // int numero = (int) (Math.random() * 12) + 1;

        if (numero == 7 || numero == 12) {
            // GANADOR -> redirect (cambia la URL en el navegador)
            resp.sendRedirect(req.getContextPath() + "/resultado?estado=ganador&numero=" + numero);

        } else if (numero == 3 || numero == 10) {
            // PERDEDOR -> redirect (cambia la URL en el navegador)
            resp.sendRedirect(req.getContextPath() + "/resultado?estado=perdedor&numero=" + numero);

        } else {
            // Cualquier otro número -> forward a la pantalla inicial con mensaje
            req.setAttribute("mensaje", "Vuelve a intentar");
            req.setAttribute("numero", numero);
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
        }
    }

    // Por si alguien entra directo por GET, lo mandamos al index
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        resp.sendRedirect(req.getContextPath() + "/index.jsp");
    }
}
