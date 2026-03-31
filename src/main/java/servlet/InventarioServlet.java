package servlet;

import conexion.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/inventario")
public class InventarioServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String accion = request.getParameter("accion");

        try {
            Connection cn = Conexion.getConexion();

            if (accion.equals("agregar")) {

                PreparedStatement ps = cn.prepareStatement(
                    "INSERT INTO productos(nombre,codigo_barras,precio,stock) VALUES (?,?,?,?)"
                );

                ps.setString(1, request.getParameter("nombre"));
                ps.setString(2, request.getParameter("codigo"));
                ps.setDouble(3, Double.parseDouble(request.getParameter("precio")));
                ps.setInt(4, Integer.parseInt(request.getParameter("stock")));

                ps.executeUpdate();

            } else if (accion.equals("editar")) {

                PreparedStatement ps = cn.prepareStatement(
                    "UPDATE productos SET nombre=?, codigo_barras=?, precio=?, stock=? WHERE id=?"
                );

                ps.setString(1, request.getParameter("nombre"));
                ps.setString(2, request.getParameter("codigo"));
                ps.setDouble(3, Double.parseDouble(request.getParameter("precio")));
                ps.setInt(4, Integer.parseInt(request.getParameter("stock")));
                ps.setInt(5, Integer.parseInt(request.getParameter("id")));

                ps.executeUpdate();

            } else if (accion.equals("eliminar")) {

                PreparedStatement ps = cn.prepareStatement(
                    "DELETE FROM productos WHERE id=?"
                );

                ps.setInt(1, Integer.parseInt(request.getParameter("id")));
                ps.executeUpdate();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("inventario.jsp");
    }
}