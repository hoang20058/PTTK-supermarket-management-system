<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="dao.ImportInvoiceDAO,model.ImportInvoice,model.ImportInvoiceDetail,model.Item,java.text.DecimalFormat,java.text.SimpleDateFormat"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thông tin phiếu nhập</title>
</head>
<%
    // =========================================================================
    // 1. LẤY THUỘC TÍNH ĐỐI TƯỢNG ẨN (Theo Class Diagram: ImportInvoiceItemListView.jsp)
    //    - importInvoice : ImportInvoice (lấy phiếu nhập đã chọn từ danh sách phiếu nhập)
    // =========================================================================
    request.setCharacterEncoding("UTF-8");
    ImportInvoice importInvoice = null;

    String importInvoiceIdStr = request.getParameter("importInvoiceId");
    String action = request.getParameter("btnExport");

    if (importInvoiceIdStr != null && !importInvoiceIdStr.trim().isEmpty()) {
        try {
            int invId = Integer.parseInt(importInvoiceIdStr.trim());
            ImportInvoice[] invoiceList = (ImportInvoice[]) session.getAttribute("importInvoiceList");
            if (invoiceList != null) {
                for (ImportInvoice inv : invoiceList) {
                    if (inv.getId() == invId) {
                        importInvoice = inv;
                        session.setAttribute("selectedImportInvoice", importInvoice);
                        break;
                    }
                }
            }
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }
    } else {
        importInvoice = (ImportInvoice) session.getAttribute("selectedImportInvoice");
    }
%>
<%
    // =========================================================================
    // 2. XỬ LÝ NGHIỆP VỤ TRONG TRANG (Theo Sequence Diagram: ImportInvoiceItemListView -> ImportInvoiceDAO)
    //    - Gọi ImportInvoiceDAO.getImportInvoiceDetail(importInvoice.getId()) : ImportInvoiceDetail[]
    // =========================================================================
    ImportInvoiceDetail[] details = null;
    if (importInvoice != null) {
        ImportInvoiceDAO invoiceDAO = new ImportInvoiceDAO();
        details = invoiceDAO.getImportInvoiceDetail(importInvoice.getId());
        importInvoice.setListimportID(details);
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
    int totalItems = (details != null) ? details.length : 0;
    int totalPages = (int) Math.ceil((double) totalItems / pageSize);
    if (currentPage < 1) currentPage = 1;
    if (totalPages > 0 && currentPage > totalPages) currentPage = totalPages;
    int startIndex = (currentPage - 1) * pageSize;
    int endIndex = Math.min(startIndex + pageSize, totalItems);

    DecimalFormat df = new DecimalFormat("#,##0.##");
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
%>
<body>
    <h2>Thông tin phiếu nhập</h2>

    <% if (action != null) { %>
        <p><b>Đã xuất thống kê phiếu nhập thành công!</b></p>
    <% } %>

    <!-- Thành phần giao diện: các nhãn thông tin phiếu nhập (label) -->
    <p>Mã phiếu: <label id="lblimportInvoiceCode"><%= importInvoice != null ? "PN-" + importInvoice.getId() : "" %></label></p>
    <p>Ngày nhập: <label id="lblimportDate"><%= (importInvoice != null && importInvoice.getImportDate() != null) ? sdf.format(importInvoice.getImportDate()) : "" %></label></p>
    <p>Nhà cung cấp: <label id="lblsupplierName"><%= (importInvoice != null && importInvoice.getSupplier() != null && importInvoice.getSupplier().getSupplierName() != null) ? importInvoice.getSupplier().getSupplierName() : "" %></label></p>
    <p>Nhân viên lập phiếu: <label id="lblstaffName"><%= (importInvoice != null && importInvoice.getWarehouse() != null && importInvoice.getWarehouse().getFullName() != null) ? importInvoice.getWarehouse().getFullName() : "" %></label></p>

    <p><b>Danh sách mặt hàng:</b></p>

    <!-- Thành phần giao diện: -tblItemList : Table -->
    <table id="tblItemList" name="tblItemList" border="1" cellpadding="4" cellspacing="0">
        <thead>
            <tr>
                <th>Mã hàng</th>
                <th>Tên hàng</th>
                <th>Đơn vị tính</th>
                <th>Số lượng</th>
                <th>Đơn giá nhập</th>
                <th>Thành tiền</th>
                <th>Hình ảnh</th>
                <th>Danh mục</th>
            </tr>
        </thead>
        <tbody>
            <%
                if (details != null && details.length > 0) {
                    for (int i = startIndex; i < endIndex; i++) {
                        ImportInvoiceDetail detail = details[i];
                        Item it = detail.getItem();
            %>
                <tr>
                    <td><%= (it != null && it.getItemCode() != null) ? it.getItemCode() : "" %></td>
                    <td><%= (it != null && it.getItemName() != null) ? it.getItemName() : "" %></td>
                    <td><%= (it != null && it.getUnit() != null) ? it.getUnit() : "" %></td>
                    <td><%= detail.getQuantity() %></td>
                    <td><%= df.format(detail.getImportPrice()) %> VNĐ</td>
                    <td><%= df.format(detail.getSubTotal()) %> VNĐ</td>
                    <td>
                        <% if (it != null && it.getImage() != null && !it.getImage().isEmpty()) { %>
                            <img src="<%= it.getImage() %>"
                                  alt="<%= it.getItemName() %>"
                                  width="45" height="45" />
                        <% } %>
                    </td>
                    <td><%= (it != null && it.getItemCategory() != null && it.getItemCategory().getCategoryName() != null) ? it.getItemCategory().getCategoryName() : "" %></td>
                </tr>
            <%      }
                } %>
        </tbody>
    </table>

    <% if (totalPages > 1 && importInvoice != null) { %>
        <p>
            Trang:
            <% for (int p = 1; p <= totalPages; p++) {
                if (p == currentPage) { %>
                    <b>[<%= p %>]</b>&nbsp;
                <% } else { %>
                    <a href="ImportInvoiceItemListView.jsp?importInvoiceId=<%= importInvoice.getId() %>&page=<%= p %>"><%= p %></a>&nbsp;
                <% }
            } %>
        </p>
    <% } %>

    <!-- Thành phần giao diện: -lblTotalAmount : label -->
    <p>
        Tổng giá trị:
        <label id="lblTotalAmount">
            <%= (importInvoice != null && importInvoice.getSubtotal() > 0) ? df.format(importInvoice.getSubtotal()) + " VNĐ" : "" %>
        </label>
    </p>

    <!-- Thành phần giao diện: -btnCancel : link, -btnExport : submit -->
    <form action="ImportInvoiceItemListView.jsp<%= importInvoice != null ? "?importInvoiceId=" + importInvoice.getId() : "" %>" method="POST">
        <a href="SupplierImportInvoiceView.jsp<%= (importInvoice != null && importInvoice.getSupplier() != null) ? "?supplierId=" + importInvoice.getSupplier().getId() : "" %>" id="btnCancel" name="btnCancel"><button type="button">Quay lại</button></a>
        &nbsp;
        <input type="submit" id="btnExport" name="btnExport" value="Xuất thống kê" />
    </form>
</body>
</html>
