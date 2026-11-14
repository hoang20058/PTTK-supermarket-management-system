package dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Supplier;

public class SupplierDAO extends DAO {

    public SupplierDAO() {
        super();
    }

    public Supplier[] getSupplierNamebyItem(int Itemid) {
        List<Supplier> list = new ArrayList<>();
        String sql = "SELECT s.id, s.supplierCode, s.supplierName, s.email, s.phoneNumber, s.address " +
                     "FROM tblSupplier s " +
                     "WHERE s.id IN (" +
                     "    SELECT inv.tblSupplierid " +
                     "    FROM tblImportInvoice inv " +
                     "    JOIN tblImportInvoiceDetail d ON inv.id = d.tblImportInvoiceid " +
                     "    WHERE d.tblItemid = ?" +
                     ")";

        if (this.con == null) {
            return new Supplier[0];
        }

        try (PreparedStatement ps = this.con.prepareStatement(sql)) {
            ps.setInt(1, Itemid);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Supplier s = new Supplier();
                    s.setId(rs.getInt("id"));
                    s.setSupplierCode(rs.getString("supplierCode"));
                    s.setSupplierName(rs.getString("supplierName"));
                    s.setEmail(rs.getString("email"));
                    s.setPhoneNumber(rs.getString("phoneNumber"));
                    s.setAddress(rs.getString("address"));
                    list.add(s);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list.toArray(new Supplier[0]);
    }
}
