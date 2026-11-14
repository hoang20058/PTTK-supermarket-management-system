<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.SupplierDAO" %>
<%@ page import="model.Item" %>
<%@ page import="model.Supplier" %>
<%@ page import="java.text.DecimalFormat" %>
<%
    request.setCharacterEncoding("UTF-8");
    String idParam = request.getParameter("id");

    // Thuộc tính ẩn đối tượng theo đúng thiết kế Class Diagram: -item : Item
    Item item = null;
    Supplier[] suppliers = null;

    if (idParam != null && !idParam.trim().isEmpty()) {
        try {
            int itemId = Integer.parseInt(idParam);
            Item[] searchItemList = (Item[]) session.getAttribute("searchItemList");
            if (searchItemList != null) {
                for (Item it : searchItemList) {
                    if (it.getId() == itemId) {
                        item = it;
                        session.setAttribute("selectedItem", item);
                        break;
                    }
                }
            }
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }
    } else {
        item = (Item) session.getAttribute("selectedItem");
    }

    if (item != null) {
        SupplierDAO supplierDAO = new SupplierDAO();
        suppliers = supplierDAO.getSupplierNamebyItem(item.getId());
    }

    DecimalFormat currencyFormatter = new DecimalFormat("#,###");

    String supplierNamesDisplay = "";
    if (suppliers != null && suppliers.length > 0) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < suppliers.length; i++) {
            if (suppliers[i] != null && suppliers[i].getSupplierName() != null) {
                if (sb.length() > 0) {
                    sb.append(", ");
                }
                sb.append(suppliers[i].getSupplierName());
            }
        }
        supplierNamesDisplay = sb.toString();
    }

    String lastTxtItemName = (String) session.getAttribute("lastTxtItemName");
    String lastSearchPage = (String) session.getAttribute("lastSearchPage");
    String backUrl = "searchItemView.jsp";
    if (lastTxtItemName != null) {
        backUrl += "?txtItemName=" + java.net.URLEncoder.encode(lastTxtItemName, "UTF-8");
        if (lastSearchPage != null) {
            backUrl += "&page=" + lastSearchPage;
        }
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thông tin mặt hàng - Hệ thống Siêu thị</title>
</head>
<body>
    <h2>Thông tin mặt hàng</h2>

    <% if (item != null) { %>
        <form action="itemDetailView.jsp?id=<%= item.getId() %>" method="POST">
            <table border="0" cellpadding="15" cellspacing="0">
                <tr>
                    <td valign="top">
                        <p>Mã hàng: <label id="lblitemCode"><%= (item.getItemCode() != null) ? item.getItemCode() : "" %></label></p>
                        <p>Tên hàng: <label id="lblitemName"><%= item.getItemName() %></label></p>
                        <p>Danh mục: <label id="lblCategory"><%= (item.getItemCategory() != null) ? item.getItemCategory().getCategoryName() : "" %></label></p>
                        <p>Đơn giá bán: <label id="lblunitPrice"><%= currencyFormatter.format(item.getSellingPrice()) %> đ</label></p>
                        <p>Đơn vị tính: <label id="lblUnit"><%= (item.getUnit() != null) ? item.getUnit() : "" %></label></p>
                        <p>Số lượng tồn: <label id="lblStock"><%= item.getStock() %></label></p>
                        <p>Nhà cung cấp: <label id="lblsupplierName"><%= (!supplierNamesDisplay.isEmpty()) ? supplierNamesDisplay : "Không có" %></label></p>
                        <p>Mô tả: <label id="lblDescription"><%= (item.getDescription() != null) ? item.getDescription() : "" %></label></p>
                    </td>
                    <td valign="middle">
                        <% if (item.getImage() != null && !item.getImage().isEmpty()) { %>
                            <img id="imgItem" name="imgItem"
                                 src="<%= item.getImage() %>"
                                 alt="<%= item.getItemName() %>"
                                 width="220" />
                        <% } else { %>
                            <img id="imgItem" name="imgItem" src="" alt="Không có ảnh" />
                        <% } %>
                    </td>
                </tr>
            </table>

            <p>
                <a href="<%= backUrl %>" id="btnCancel" name="btnCancel"><button type="button">Quay lại</button></a>
                &nbsp;
                <a href="#" id="btnOrder" name="btnOrder"><button type="button">Đặt hàng</button></a>
                &nbsp;
                <input type="submit" id="btnAddCart" name="btnAddCart" value="Thêm vào giỏ" />
            </p>
        </form>
    <% } else { %>
        <p>Không tìm thấy thông tin mặt hàng.</p>
        <p><a href="searchItemView.jsp"><button type="button">Quay lại tìm kiếm</button></a></p>
    <% } %>
</body>
</html>
