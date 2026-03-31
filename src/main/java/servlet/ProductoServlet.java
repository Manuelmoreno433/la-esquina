package servlet;

import conexion.Conexion;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/producto")
public class ProductoServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String accion = request.getParameter("accion");

        try {
            Connection cn = Conexion.getConexion();

            if (accion.equals("agregar")) {

                PreparedStatement ps = cn.prepareStatement(
                    "INSERT INTO productos(codigo_barras,nombre,precio,stock) VALUES (?,?,?,?)"
                );

                ps.setString(1, request.getParameter("codigo"));
                ps.setString(2, request.getParameter("nombre"));
                ps.setInt(3, Integer.parseInt(request.getParameter("precio")));
                ps.setInt(4, Integer.parseInt(request.getParameter("stock")));

                ps.executeUpdate();
            }

            if (accion.equals("eliminar")) {

                PreparedStatement ps = cn.prepareStatement(
                    "DELETE FROM productos WHERE id=?"
                );

                ps.setInt(1, Integer.parseInt(request.getParameter("id")));
                ps.executeUpdate();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("productos.jsp");
    }
}
