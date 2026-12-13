package dao;

import conexiones.conectorMysql;
import java.sql.*;

public class EstudianteDAO {
    private conectorMysql mysql = new conectorMysql();

    public void consultarEstudiantes() throws SQLException {
        String sql = "SELECT id, nombre, apellido, carrera, edad, promedio FROM estudiantes";
        try (Connection c = mysql.conectar();
             Statement st = c.createStatement();
             ResultSet r = st.executeQuery(sql)) {
            while (r.next()) {
                System.out.println(r.getInt("id") + " | " +
                        r.getString("nombre") + " " +
                        r.getString("apellido") + " | " +
                        r.getString("carrera") + " | " +
                        r.getInt("edad") + " | " +
                        r.getDouble("promedio"));
            }
        }
    }
}
