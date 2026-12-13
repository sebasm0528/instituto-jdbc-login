package dao;

import conexiones.conectorMysql;
import java.sql.*;

public class AsignaturaDAO {
    private conectorMysql mysql = new conectorMysql();

    public void consultarAsignaturas() throws SQLException {
        String sql = "SELECT id, nombre, creditos FROM asignaturas";
        try (Connection c = mysql.conectar();
             Statement st = c.createStatement();
             ResultSet r = st.executeQuery(sql)) {
            while (r.next()) {
                System.out.println(r.getInt("id") + " | " +
                        r.getString("nombre") + " | " +
                        r.getInt("creditos"));
            }
        }
    }
}
