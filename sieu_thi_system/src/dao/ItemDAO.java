package dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Item;
import model.ItemCategory;

public class ItemDAO extends DAO {

    public ItemDAO() {
        super();
    }

    public Item[] searchItembyName(String itemName) {
        List<Item> list = new ArrayList<>();
        if (this.con == null) {
            return new Item[0];
        }

        String sql = "SELECT i.id, i.itemCode, i.itemName, i.description, i.sellingPrice, "
                   + "       i.unit, i.stock, i.image, i.tblItemCategoryid, "
                   + "       c.categoryName, c.description AS cat_desc "
                   + "FROM tblItem i "
                   + "LEFT JOIN tblItemCategory c ON i.tblItemCategoryid = c.id "
                   + "WHERE i.itemName LIKE ? AND i.stock > 0 "
                   + "ORDER BY i.id ASC";

        String queryParam = "%";
        if (itemName != null) {
            queryParam = "%" + itemName.trim() + "%";
        }

        try (PreparedStatement ps = this.con.prepareStatement(sql)) {
            ps.setString(1, queryParam);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Item item = new Item();
                    item.setId(rs.getInt("id"));
                    item.setItemCode(rs.getString("itemCode"));
                    item.setItemName(rs.getString("itemName"));
                    item.setDescription(rs.getString("description"));
                    item.setSellingPrice(rs.getDouble("sellingPrice"));
                    item.setUnit(rs.getString("unit"));
                    item.setStock(rs.getInt("stock"));
                    item.setImage(rs.getString("image"));

                    int catId = rs.getInt("tblItemCategoryid");
                    if (!rs.wasNull()) {
                        ItemCategory category = new ItemCategory();
                        category.setId(catId);
                        category.setCategoryName(rs.getString("categoryName"));
                        category.setDescription(rs.getString("cat_desc"));
                        item.setItemCategory(category);
                    }

                    list.add(item);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list.toArray(new Item[0]);
    }
}
