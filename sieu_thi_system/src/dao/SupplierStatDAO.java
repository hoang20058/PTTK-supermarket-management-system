package dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.SupplierStat;

public class SupplierStatDAO extends DAO {

    public SupplierStatDAO() {
        super();
    }

    public SupplierStat[] getSupplierbyPeriod(String startDate, String endDate) {
        List<SupplierStat> list = new ArrayList<>();
        if (this.con == null) {
            return new SupplierStat[0];
        }

        String sql = "SELECT s.id, s.supplierCode, s.supplierName, s.email, s.phoneNumber, s.address, "
                   + "COUNT(DISTINCT i.id) AS totalInvoiceCount, "
                   + "COALESCE(SUM(d.quantity * d.importPrice), 0) AS importRevenue "
                   + "FROM tblSupplier s "
                   + "JOIN tblImportInvoice i ON s.id = i.tblSupplierid "
                   + "LEFT JOIN tblImportInvoiceDetail d ON i.id = d.tblImportInvoiceid "
                   + "WHERE i.importDate >= ? AND i.importDate <= ? "
                   + "GROUP BY s.id, s.supplierCode, s.supplierName, s.email, s.phoneNumber, s.address "
                   + "ORDER BY importRevenue DESC";

        String startParam = startDate;
        String endParam = endDate;
        if (startParam != null && !startParam.contains(" ")) {
            startParam += " 00:00:00";
        }
        if (endParam != null && !endParam.contains(" ")) {
            endParam += " 23:59:59";
        }

        try (PreparedStatement ps = this.con.prepareStatement(sql)) {
            ps.setString(1, startParam);
            ps.setString(2, endParam);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    SupplierStat stat = new SupplierStat();
                    stat.setId(rs.getInt("id"));
                    stat.setSupplierCode(rs.getString("supplierCode"));
                    stat.setSupplierName(rs.getString("supplierName"));
                    stat.setEmail(rs.getString("email"));
                    stat.setPhoneNumber(rs.getString("phoneNumber"));
                    stat.setAddress(rs.getString("address"));
                    stat.setTotalInvoiceCount(rs.getInt("totalInvoiceCount"));
                    stat.setImportRevenue(rs.getDouble("importRevenue"));
                    list.add(stat);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list.toArray(new SupplierStat[0]);
    }
}
