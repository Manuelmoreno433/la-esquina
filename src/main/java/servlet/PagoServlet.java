package servlet;

import conexion.Conexion;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/pago")
public class PagoServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession sesion = request.getSession();
        List<Map<String, Object>> carrito =
                (List<Map<String, Object>>) sesion.getAttribute("carrito");

        String metodo = request.getParameter("metodo");

        if (carrito == null || carrito.isEmpty()) {
            response.sendRedirect("ticket.jsp");
            return;
        }

        double total = 0;

        try {
            Connection cn = Conexion.getConexion();

            int idUsuario = (int) sesion.getAttribute("id_usuario");

            // 🔥 calcular total
            for (Map<String, Object> item : carrito) {
                int cantidad = (int) item.get("cantidad");
                double precio = Double.parseDouble(item.get("precio").toString());
                total += cantidad * precio;
            }

            // 🔥 insertar venta
            PreparedStatement ps = cn.prepareStatement(
                "INSERT INTO ventas (fecha, total, id_usuario) VALUES (NOW(), ?, ?)",
                Statement.RETURN_GENERATED_KEYS
            );
            ps.setDouble(1, total);
            ps.setInt(2, idUsuario);
            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            int idVenta = 0;

            if (rs.next()) {
                idVenta = rs.getInt(1);
            }

            // 🔥 detalle venta
            for (Map<String, Object> item : carrito) {

                PreparedStatement ps2 = cn.prepareStatement(
                    "INSERT INTO detalle_venta (id_venta, id_producto, cantidad, precio) VALUES (?,?,?,?)"
                );

                ps2.setInt(1, idVenta);
                ps2.setInt(2, (int) item.get("id"));
                ps2.setInt(3, (int) item.get("cantidad"));
                ps2.setDouble(4, Double.parseDouble(item.get("precio").toString()));

                ps2.executeUpdate();
            }

            // 🔥 pago
            PreparedStatement ps3 = cn.prepareStatement(
                "INSERT INTO pagos (id_venta, metodo, monto) VALUES (?,?,?)"
            );

            ps3.setInt(1, idVenta);
            ps3.setString(2, metodo);
            ps3.setDouble(3, total);
            ps3.executeUpdate();

            // guardar datos para el ticket
            sesion.setAttribute("carrito_ticket", carrito);

            // limpiar carrito original
            sesion.removeAttribute("carrito");

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("ticket.jsp");
    }
}
