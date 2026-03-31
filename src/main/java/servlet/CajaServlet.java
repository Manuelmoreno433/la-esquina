package servlet;

import conexion.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/caja")
public class CajaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        try {
            Connection cn = Conexion.getConexion();

            // 🟢 ABRIR CAJA
            if (accion.equals("abrir")) {

                double monto = Double.parseDouble(request.getParameter("monto"));

                PreparedStatement ps = cn.prepareStatement(
                    "INSERT INTO caja (fecha_inicio, monto_inicial) VALUES (NOW(), ?)"
                );
                ps.setDouble(1, monto);
                ps.executeUpdate();
            }

            // 🔴 CERRAR CAJA CON CALCULO REAL
            if (accion.equals("cerrar")) {

    double montoContado = Double.parseDouble(request.getParameter("monto_contado"));

    // 🔹 obtener caja abierta
    PreparedStatement psCaja = cn.prepareStatement(
        "SELECT * FROM caja WHERE fecha_fin IS NULL LIMIT 1"
    );
    ResultSet rsCaja = psCaja.executeQuery();

    if (rsCaja.next()) {

        int idCaja = rsCaja.getInt("id");
        double montoInicial = rsCaja.getDouble("monto_inicial");

        // 🔹 ventas del día
        PreparedStatement psVentas = cn.prepareStatement(
            "SELECT IFNULL(SUM(total),0) FROM ventas WHERE DATE(fecha)=CURDATE()"
        );
        ResultSet rsVentas = psVentas.executeQuery();

        double totalVentas = 0;
        if (rsVentas.next()) {
            totalVentas = rsVentas.getDouble(1);
        }

        // 🔹 egresos
        PreparedStatement psEgresos = cn.prepareStatement(
            "SELECT IFNULL(SUM(monto),0) FROM movimientos_caja WHERE tipo='egreso' AND DATE(fecha)=CURDATE()"
        );
        ResultSet rsEgresos = psEgresos.executeQuery();

        double totalEgresos = 0;
        if (rsEgresos.next()) {
            totalEgresos = rsEgresos.getDouble(1);
        }

        // 🔹 total esperado
        double montoFinal = montoInicial + totalVentas - totalEgresos;

        // 🔹 diferencia
        double diferencia = montoContado - montoFinal;

        // 🔹 guardar cierre
        PreparedStatement psUpdate = cn.prepareStatement(
            "UPDATE caja SET fecha_fin = NOW(), monto_final = ?, diferencia = ? WHERE id = ?"
        );
        psUpdate.setDouble(1, montoFinal);
        psUpdate.setDouble(2, diferencia);
        psUpdate.setInt(3, idCaja);
        psUpdate.executeUpdate();
    }
}

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("caja.jsp");
    }
}