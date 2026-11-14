package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DAO {
    protected Connection con;

    public DAO() {
        if (this.con == null) {
            String dbClass = "com.mysql.cj.jdbc.Driver";
            String user = "root";
            String pass = "passmysqlminiminz"; // Mặc định MySQL root
            String[] dbUrls = new String[] {
                "jdbc:mysql://localhost:3306/sieuthi?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Ho_Chi_Minh&characterEncoding=UTF-8"
            };

            try {
                Class.forName(dbClass);
            } catch (Exception e) {
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                } catch (Exception ex) {
                    ex.printStackTrace();
                }
            }

            for (String url : dbUrls) {
                try {
                    this.con = DriverManager.getConnection(url, user, pass);
                    if (this.con != null && !this.con.isClosed()) {
                        break;
                    }
                } catch (Exception ignored) {
                }
            }
        }
    }
}
