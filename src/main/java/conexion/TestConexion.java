
package conexion;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class TestConexion {

    public static void main(String[] args) {
        // Cambia estos datos por los de tu base de datos
        String url = "jdbc:mysql://localhost:3306/la_esquina?serverTimezone=UTC";
        String user = "root";
        String password = "Manuel37";

        Connection conn = null;

        try {
            // Cargar el driver (opcional en MySQL 8+, pero ayuda a depurar)
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("Driver cargado correctamente.");

            // Intentar la conexión
            conn = DriverManager.getConnection(url, user, password);
            System.out.println("Conexión exitosa a la base de datos!");

        } catch (ClassNotFoundException e) {
            System.out.println("Error: No se pudo cargar el driver JDBC.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Error: No se pudo conectar a la base de datos.");
            e.printStackTrace();
        } finally {
            // Cerrar la conexión si se abrió
            if (conn != null) {
                try {
                    conn.close();
                    System.out.println("Conexión cerrada.");
                } catch (SQLException e) {
                    System.out.println("Error al cerrar la conexión.");
                    e.printStackTrace();
                }
            }
        }
    }
}
