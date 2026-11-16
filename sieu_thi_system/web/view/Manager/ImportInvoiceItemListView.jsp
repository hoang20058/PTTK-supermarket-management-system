<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="dao.ImportInvoiceDAO,model.ImportInvoice,model.ImportInvoiceDetail,model.Item,java.text.DecimalFormat,java.text.SimpleDateFormat"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thông tin phiếu nhập</title>
</head>
<%
    // 1. Lấy thuộc tính ẩn theo thiết kế (-importInvoice : ImportInvoice)
    request.setCharacterEncoding("UTF-8");

    ImportInvoice importInvoice = null;
    String invoiceId = request.getParameter("importInvoiceId");
    String action = request.getParameter("btnExport");

    ImportInvoice[] invoiceList = (ImportInvoice[]) session.getAttribute("importInvoiceList");

    if (invoiceId != null && !invoiceId.trim().isEmpty()) {
        if (invoiceList != null) {
            for (ImportInvoice invoice : invoiceList) {
                if (invoice != null && String.valueOf(invoice.getId()).equals(invoiceId.trim())) {
                    importInvoice = invoice;
                    session.setAttribute("selectedImportInvoice", importInvoice);
                    break;
                }
            }
        }
    } else {
        importInvoice = (ImportInvoice) session.getAttribute("selectedImportInvoice");
    }
%>
<%
    // 2. Xử lý nghiệp vụ lấy chi tiết các mặt hàng của phiếu nhập (ImportInvoiceItemListView -> ImportInvoiceDAO)
    ImportInvoiceDetail[] details = null;
    if (importInvoice != null) {
        ImportInvoiceDAO invoiceDAO = new ImportInvoiceDAO();
        details = invoiceDAO.getImportInvoiceDetail(importInvoice.getId());
        importInvoice.setListimportID(details);
    }
%>
<%
    // 3. Phân trang kết quả (10 mặt hàng / trang) và chuẩn bị dữ liệu hiển thị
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
    if (currentPage < 1) {
        currentPage = 1;
    }
    if (totalPages > 0 && currentPage > totalPages) {
        currentPage = totalPages;
    }
    int startIndex = (currentPage - 1) * pageSize;
    int endIndex = Math.min(startIndex + pageSize, totalItems);

    DecimalFormat df = new DecimalFormat("#,##0.##");
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");

    String invoiceCode = "";
    String importDateStr = "";
    String supplierName = "";
    String staffName = "";
    String totalAmountStr = "";
    String formActionUrl = "ImportInvoiceItemListView.jsp";
    String backUrl = "SupplierImportInvoiceView.jsp";

    if (importInvoice != null) {
        invoiceCode = "PN-" + importInvoice.getId();
        formActionUrl += "?importInvoiceId=" + importInvoice.getId();
        if (importInvoice.getImportDate() != null) {
            importDateStr = sdf.format(importInvoice.getImportDate());
        }
        if (importInvoice.getSupplier() != null) {
            if (importInvoice.getSupplier().getSupplierName() != null) {
                supplierName = importInvoice.getSupplier().getSupplierName();
            }
            backUrl += "?supplierId=" + importInvoice.getSupplier().getId();
        }
        if (importInvoice.getWarehouse() != null && importInvoice.getWarehouse().getFullName() != null) {
            staffName = importInvoice.getWarehouse().getFullName();
        }
        if (importInvoice.getSubtotal() > 0) {
            totalAmountStr = df.format(importInvoice.getSubtotal()) + " VNĐ";
        }
    }

    String download = request.getParameter("download");
    if (download != null) {
        startIndex = 0;
        endIndex = totalItems;
        response.setContentType("application/vnd.ms-excel; charset=UTF-8");
        response.setHeader("Content-Disposition", "attachment; filename=\"ThongKe_" + invoiceCode + ".xls\"");
    }
%>
<body>
    <h2>Thông tin phiếu nhập</h2>

    <% if (action != null && download == null) { %>
        <p><b>Đã xuất thống kê phiếu nhập thành công!</b></p>
        <iframe src="<%= formActionUrl + (formActionUrl.contains("?") ? "&" : "?") %>download=1" style="display:none;"></iframe>
    <% } %>

    <p>Mã phiếu: <label id="lblimportInvoiceCode"><%= invoiceCode %></label></p>
    <p>Ngày nhập: <label id="lblimportDate"><%= importDateStr %></label></p>
    <p>Nhà cung cấp: <label id="lblsupplierName"><%= supplierName %></label></p>
    <p>Nhân viên lập phiếu: <label id="lblstaffName"><%= staffName %></label></p>

    <p><b>Danh sách mặt hàng:</b></p>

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
                        String itemCode = "";
                        String itemName = "";
                        String unit = "";
                        String image = "";
                        String categoryName = "";
                        if (it != null) {
                            if (it.getItemCode() != null) itemCode = it.getItemCode();
                            if (it.getItemName() != null) itemName = it.getItemName();
                            if (it.getUnit() != null) unit = it.getUnit();
                            if (it.getImage() != null) image = it.getImage();
                            if (it.getItemCategory() != null && it.getItemCategory().getCategoryName() != null) {
                                categoryName = it.getItemCategory().getCategoryName();
                            }
                        }
            %>
                <tr>
                    <td><%= itemCode %></td>
                    <td><%= itemName %></td>
                    <td><%= unit %></td>
                    <td><%= detail.getQuantity() %></td>
                    <td><%= df.format(detail.getImportPrice()) %> VNĐ</td>
                    <td><%= df.format(detail.getSubTotal()) %> VNĐ</td>
                    <td>
                        <% if (!image.isEmpty()) { %>
                            <img src="<%= image %>"
                                 alt="<%= itemName %>"
                                 width="45" height="45" />
                        <% } %>
                    </td>
                    <td><%= categoryName %></td>
                </tr>
            <%      }
                } %>
        </tbody>
    </table>

    <% if (download == null && totalPages > 1 && importInvoice != null) { %>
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

    <p>
        Tổng giá trị:
        <label id="lblTotalAmount"><%= totalAmountStr %></label>
    </p>

    <% if (download == null) { %>
        <form action="<%= formActionUrl %>" method="POST">
            <a href="<%= backUrl %>" id="btnCancel" name="btnCancel"><button type="button">Quay lại</button></a>
            &nbsp;
            <input type="submit" id="btnExport" name="btnExport" value="Xuất thống kê" />
        </form>
    <% } %>
</body>
</html>
