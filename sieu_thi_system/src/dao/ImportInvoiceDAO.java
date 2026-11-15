package dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.ImportInvoice;
import model.ImportInvoiceDetail;
import model.Item;
import model.ItemCategory;
import model.Supplier;
import model.WarehouseStaff;

public class ImportInvoiceDAO extends DAO {

    public ImportInvoiceDAO() {
        super();
    }

    public ImportInvoice[] getImportInvoicebySupplier(Supplier supplier, String startDate, String endDate) {
        List<ImportInvoice> list = new ArrayList<>();
        if (supplier == null || this.con == null) {
            return new ImportInvoice[0];
        }

        String sql = "SELECT i.id, i.importDate, i.note, i.tblSupplierid, "
                   + "i.tblWarehouseStafftblStafftblUserid, "
                   + "u.fullname, u.username, "
                   + "COALESCE(SUM(d.quantity * d.importPrice), 0) AS subtotal "
                   + "FROM tblImportInvoice i "
                   + "LEFT JOIN tblUser u ON i.tblWarehouseStafftblStafftblUserid = u.id "
                   + "LEFT JOIN tblImportInvoiceDetail d ON i.id = d.tblImportInvoiceid "
                   + "WHERE i.tblSupplierid = ? AND i.importDate >= ? AND i.importDate <= ? "
                   + "GROUP BY i.id, i.importDate, i.note, i.tblSupplierid, i.tblWarehouseStafftblStafftblUserid, u.fullname, u.username "
                   + "ORDER BY i.importDate DESC";

        String startParam = startDate;
        String endParam = endDate;
        if (startParam != null && !startParam.contains(" ")) {
            startParam += " 00:00:00";
        }
        if (endParam != null && !endParam.contains(" ")) {
            endParam += " 23:59:59";
        }

        try (PreparedStatement ps = this.con.prepareStatement(sql)) {
            ps.setInt(1, supplier.getId());
            ps.setString(2, startParam);
            ps.setString(3, endParam);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ImportInvoice invoice = new ImportInvoice();
                    invoice.setId(rs.getInt("id"));
                    invoice.setImportDate(rs.getTimestamp("importDate"));
                    invoice.setNote(rs.getString("note"));
                    invoice.setSubtotal(rs.getDouble("subtotal"));
                    invoice.setSupplier(supplier);

                    WarehouseStaff ws = new WarehouseStaff();
                    ws.setId(rs.getInt("tblWarehouseStafftblStafftblUserid"));
                    ws.setFullName(rs.getString("fullname"));
                    ws.setUsername(rs.getString("username"));
                    invoice.setWarehouse(ws);

                    list.add(invoice);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list.toArray(new ImportInvoice[0]);
    }

    public ImportInvoiceDetail[] getImportInvoiceDetail(int importInvoiceId) {
        List<ImportInvoiceDetail> list = new ArrayList<>();
        if (this.con == null) {
            return new ImportInvoiceDetail[0];
        }

        String sql = "SELECT d.id AS detailId, d.quantity, d.importPrice, "
                   + "       it.id AS itemId, it.itemCode, it.itemName, it.description AS itemDesc, "
                   + "       it.sellingPrice, it.unit, it.stock, it.image, "
                   + "       c.id AS categoryId, c.categoryName, c.description AS categoryDesc "
                   + "FROM tblImportInvoiceDetail d "
                   + "JOIN tblItem it ON d.tblItemid = it.id "
                   + "LEFT JOIN tblItemCategory c ON it.tblItemCategoryid = c.id "
                   + "WHERE d.tblImportInvoiceid = ? "
                   + "ORDER BY d.id ASC";

        try (PreparedStatement ps = this.con.prepareStatement(sql)) {
            ps.setInt(1, importInvoiceId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ItemCategory cat = null;
                    int catId = rs.getInt("categoryId");
                    if (!rs.wasNull()) {
                        cat = new ItemCategory();
                        cat.setId(catId);
                        cat.setCategoryName(rs.getString("categoryName"));
                        cat.setDescription(rs.getString("categoryDesc"));
                    }

                    Item item = new Item();
                    item.setId(rs.getInt("itemId"));
                    item.setItemCode(rs.getString("itemCode"));
                    item.setItemName(rs.getString("itemName"));
                    item.setDescription(rs.getString("itemDesc"));
                    item.setSellingPrice(rs.getDouble("sellingPrice"));
                    item.setUnit(rs.getString("unit"));
                    item.setStock(rs.getInt("stock"));
                    item.setImage(rs.getString("image"));
                    item.setItemCategory(cat);

                    ImportInvoiceDetail detail = new ImportInvoiceDetail();
                    detail.setId(rs.getInt("detailId"));
                    int qty = rs.getInt("quantity");
                    double price = rs.getDouble("importPrice");
                    detail.setQuantity(qty);
                    detail.setImportPrice(price);
                    detail.setSubTotal(qty * price);
                    detail.setItem(item);

                    list.add(detail);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list.toArray(new ImportInvoiceDetail[0]);
    }
}
