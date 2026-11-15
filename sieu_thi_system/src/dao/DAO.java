package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DAO {
    protected Connection con;

    public DAO() {
        if (this.con == null) {
            String dbClass = "com.mysql.cj.jdbc.Driver";
            String dbUrl = "jdbc:mysql://localhost:3306/sieuthi?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Ho_Chi_Minh&characterEncoding=UTF-8";
            String user = "root";
            String pass = "passmysqlminiminz";

            try {
                Class.forName(dbClass);
                this.con = DriverManager.getConnection(dbUrl, user, pass);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
