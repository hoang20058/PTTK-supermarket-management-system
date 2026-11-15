<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="dao.ItemDAO,model.Item,java.text.DecimalFormat"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Tìm kiếm mặt hàng - Hệ thống Siêu thị</title>
</head>
<%
    // =========================================================================
    // 1. THUỘC TÍNH ĐỐI TƯỢNG ẨN (Theo Class Diagram: SearchItemView.jsp)
    //    - item : Item
    // =========================================================================
    request.setCharacterEncoding("UTF-8");
    Item item = null;
    Item[] itemList = null;
%>
<%
    // =========================================================================
    // 2. XỬ LÝ NGHIỆP VỤ TRONG TRANG (Theo Sequence Diagram: SearchItemView -> ItemDAO)
    //    - Nhận từ khóa tìm kiếm từ ô nhập txtItemName
    //    - Gọi ItemDAO.searchItembyName(trimmedKeyword) trả về Item[]
    // =========================================================================
    String txtItemName = request.getParameter("txtItemName");
    String errorMsg = null;

    if (txtItemName != null) {
        String trimmedKeyword = txtItemName.trim();
        if (trimmedKeyword.isEmpty()) {
            errorMsg = "vui lòng nhập từ khóa tìm kiếm";
        } else if (trimmedKeyword.matches(".*[@#$%^&*+=\\[\\]{}|\\\\<>?~`!].*")) {
            errorMsg = "Từ khóa không hợp lệ";
        } else {
            ItemDAO itemDAO = new ItemDAO();
            itemList = itemDAO.searchItembyName(trimmedKeyword);
            session.setAttribute("searchItemList", itemList);
            session.setAttribute("lastTxtItemName", trimmedKeyword);
        }
    }
%>
<%
    // =========================================================================
    // 3. XỬ LÝ PHÂN TRANG & ĐỊNH DẠNG HIỂN THỊ (10 mặt hàng / trang)
    // =========================================================================
    int currentPage = 1;
    String pageParam = request.getParameter("page");
    if (pageParam != null) {
        try {
            currentPage = Integer.parseInt(pageParam);
        } catch (NumberFormatException e) {
            currentPage = 1;
        }
    }
    int pageSize = 10;
    int totalItems = (itemList != null) ? itemList.length : 0;
    int totalPages = (int) Math.ceil((double) totalItems / pageSize);
    if (currentPage < 1) currentPage = 1;
    if (totalPages > 0 && currentPage > totalPages) currentPage = totalPages;
    int startIndex = (currentPage - 1) * pageSize;
    int endIndex = Math.min(startIndex + pageSize, totalItems);
    session.setAttribute("lastSearchPage", String.valueOf(currentPage));

    DecimalFormat currencyFormatter = new DecimalFormat("#,###");
%>
<body>
    <h2>Tìm kiếm mặt hàng</h2>

    <!-- Thành phần giao diện: -txtItemName : text, -btnSearch : submit -->
    <form action="searchItemView.jsp" method="GET">
        <label for="txtItemName">Tên mặt hàng:</label>
        <input type="text" id="txtItemName" name="txtItemName"
               value="<%= (txtItemName != null) ? txtItemName : "" %>" />
        <input type="submit" id="btnSearch" name="btnSearch" value="Tìm kiếm" />
    </form>

    <br>

    <!-- Thành phần giao diện: -tblItemList : Table -->
    <table id="tblItem" border="1" cellpadding="4" cellspacing="0">
        <thead>
            <tr>
                <th>Mã hàng</th>
                <th>Tên hàng</th>
                <th>Đơn vị tính</th>
                <th>Số lượng tồn</th>
                <th>Đơn giá</th>
                <th>Hình ảnh</th>
                <th>Danh mục</th>
                <th></th>
            </tr>
        </thead>
        <tbody>
            <% if (itemList != null && itemList.length > 0) {
                for (int i = startIndex; i < endIndex; i++) {
                    item = itemList[i];
            %>
                <tr>
                    <td><%= (item.getItemCode() != null) ? item.getItemCode() : "" %></td>
                    <td><%= item.getItemName() %></td>
                    <td><%= (item.getUnit() != null) ? item.getUnit() : "" %></td>
                    <td><%= item.getStock() %></td>
                    <td><%= currencyFormatter.format(item.getSellingPrice()) %> đ</td>
                    <td>
                        <% if (item.getImage() != null && !item.getImage().isEmpty()) { %>
                            <img src="<%= item.getImage() %>"
                                 alt="<%= item.getItemName() %>"
                                 width="45" height="45" />
                        <% } %>
                    </td>
                    <td><%= (item.getItemCategory() != null && item.getItemCategory().getCategoryName() != null) ? item.getItemCategory().getCategoryName() : "" %></td>
                    <td>
                        <a href="itemDetailView.jsp?id=<%= item.getId() %>">Xem</a>
                    </td>
                </tr>
            <%  }
            } else if (errorMsg != null) { %>
                <tr>
                    <td colspan="8"><%= errorMsg %></td>
                </tr>
            <% } else if (txtItemName != null) { %>
                <tr>
                    <td colspan="8">Không tìm thấy mặt hàng phù hợp</td>
                </tr>
            <% } %>
        </tbody>
    </table>

    <% if (totalPages > 1) {
        String encodedKeyword = java.net.URLEncoder.encode(txtItemName.trim(), "UTF-8");
    %>
        <p>
            Trang:
            <% for (int p = 1; p <= totalPages; p++) {
                if (p == currentPage) { %>
                    <b>[<%= p %>]</b>&nbsp;
                <% } else { %>
                    <a href="searchItemView.jsp?txtItemName=<%= encodedKeyword %>&page=<%= p %>"><%= p %></a>&nbsp;
                <% }
            } %>
        </p>
    <% } %>
</body>
</html>
