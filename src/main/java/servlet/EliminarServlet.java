package servlet;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/eliminar")
public class EliminarServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int index = Integer.parseInt(request.getParameter("index"));

        HttpSession sesion = request.getSession();
        List carrito = (List) sesion.getAttribute("carrito");

        if (carrito != null && index < carrito.size()) {
            carrito.remove(index);
        }

        sesion.setAttribute("carrito", carrito);

        response.sendRedirect("ventas.jsp");
    }
}
