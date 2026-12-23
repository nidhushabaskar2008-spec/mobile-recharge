
package in.kce.wad.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBUtil {

    public static Connection getConnection() {

        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3307/mobile_db",
                "root",
                "Nidhu@2008"
            );

        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}
