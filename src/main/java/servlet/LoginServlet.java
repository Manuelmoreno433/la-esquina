package servlet;

import conexion.Conexion;
import java.io.IOException;
import java.sql.*;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String user = request.getParameter("user");
        String pass = request.getParameter("pass");

        try {
            Connection cn = Conexion.getConexion();

            PreparedStatement ps = cn.prepareStatement(
                "SELECT * FROM usuarios WHERE usuario=? AND password=?"
            );

            ps.setString(1, user);
            ps.setString(2, pass);

            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                HttpSession sesion = request.getSession();
                sesion.setAttribute("usuario", rs.getString("nombre"));
                sesion.setAttribute("id_usuario", rs.getInt("id"));

                response.sendRedirect("ventas.jsp");
            } else {
                response.sendRedirect("index.jsp?error=1");
            }

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}