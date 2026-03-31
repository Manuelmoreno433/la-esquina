package servlet;

import conexion.Conexion;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/venta")
public class VentaServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String codigo = request.getParameter("codigo");
        int cantidad = Integer.parseInt(request.getParameter("cantidad"));

        try {
            Connection cn = Conexion.getConexion();

            PreparedStatement ps = cn.prepareStatement(
                "SELECT * FROM productos WHERE codigo_barras=?"
            );
            ps.setString(1, codigo);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                String nombre = rs.getString("nombre");
                int precio = rs.getInt("precio");
                int idProducto = rs.getInt("id");
                
                HttpSession sesion = request.getSession();
                List<Map<String, Object>> carrito =
                        (List<Map<String, Object>>) sesion.getAttribute("carrito");

                if (carrito == null) {
                    carrito = new ArrayList<>();
                }

                boolean existe = false;

                for (Map<String, Object> item : carrito) {
                    if (item.get("nombre").equals(nombre)) {
                        int cantActual = (int) item.get("cantidad");
                        item.put("cantidad", cantActual + cantidad);
                        existe = true;
                        break;
                    }
                }

                if (!existe) {
                    Map<String, Object> producto = new HashMap<>();
                    producto.put("id", idProducto);
                    producto.put("nombre", nombre);
                    producto.put("precio", precio);
                    producto.put("cantidad", cantidad);

                    carrito.add(producto);
                }

                // 🔥 ACTUALIZA STOCK
                PreparedStatement ps2 = cn.prepareStatement(
                    "UPDATE productos SET stock = stock - ? WHERE codigo_barras=?"
                );
                ps2.setInt(1, cantidad);
                ps2.setString(2, codigo);
                ps2.executeUpdate();

                sesion.setAttribute("carrito", carrito);
            } else {
                System.out.println("Producto NO encontrado");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/ventas.jsp");
    }
}