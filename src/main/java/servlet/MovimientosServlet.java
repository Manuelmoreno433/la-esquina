package servlet;

import conexion.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/movimientos")
public class MovimientosServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Connection cn = Conexion.getConexion();

            String tipo = request.getParameter("tipo");
            String descripcion = request.getParameter("descripcion");
            double monto = Double.parseDouble(request.getParameter("monto"));

            // 🔒 VALIDAR CAJA ABIERTA
            PreparedStatement psCaja = cn.prepareStatement(
                "SELECT * FROM caja WHERE fecha_fin IS NULL LIMIT 1"
            );
            ResultSet rsCaja = psCaja.executeQuery();

            if (!rsCaja.next()) {
                response.sendRedirect("movimientos.jsp?error=caja_cerrada");
                return;
            }

            // 💾 GUARDAR MOVIMIENTO
            PreparedStatement ps = cn.prepareStatement(
                "INSERT INTO movimientos_caja (tipo, descripcion, monto, fecha) VALUES (?, ?, ?, NOW())"
            );

            ps.setString(1, tipo);
            ps.setString(2, descripcion);
            ps.setDouble(3, monto);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("movimientos.jsp");
    }
}