<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.ImportInvoiceDAO"%>
<%@ page import="model.ImportInvoice"%>
<%@ page import="model.Supplier"%>
<%@ page import="model.SupplierStat"%>
<%@ page import="java.text.DecimalFormat"%>
<%@ page import="java.text.SimpleDateFormat"%>
<%
    request.setCharacterEncoding("UTF-8");
    String supplierIdStr = request.getParameter("supplierId");
    String startDate = (String) session.getAttribute("statStartDate");
    String endDate = (String) session.getAttribute("statEndDate");

    ImportInvoice importInvoice = null;
    Supplier supplier = null;

    if (supplierIdStr != null && !supplierIdStr.trim().isEmpty()) {
        try {
            int supId = Integer.parseInt(supplierIdStr.trim());
            SupplierStat[] statList = (SupplierStat[]) session.getAttribute("supplierStatList");
            if (statList != null) {
                for (SupplierStat st : statList) {
                    if (st.getId() == supId) {
                        supplier = st;
                        session.setAttribute("selectedSupplier", supplier);
                        break;
                    }
                }
            }
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }
    } else {
        supplier = (Supplier) session.getAttribute("selectedSupplier");
    }

    ImportInvoice[] invoices = null;
    if (supplier != null && startDate != null && endDate != null) {
        ImportInvoiceDAO invoiceDAO = new ImportInvoiceDAO();
        invoices = invoiceDAO.getImportInvoicebySupplier(supplier, startDate, endDate);
        session.setAttribute("importInvoiceList", invoices);
    }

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
    int totalItems = (invoices != null) ? invoices.length : 0;
    int totalPages = (int) Math.ceil((double) totalItems / pageSize);
    if (currentPage < 1) currentPage = 1;
    if (totalPages > 0 && currentPage > totalPages) currentPage = totalPages;
    int startIndex = (currentPage - 1) * pageSize;
    int endIndex = Math.min(startIndex + pageSize, totalItems);

    DecimalFormat df = new DecimalFormat("#,##0.##");
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thống kê phiếu nhập</title>
</head>
<body>
    <h2>Thống kê phiếu nhập</h2>

    <p>Nhà cung cấp: <label id="lblsupplierName"><%= (supplier != null && supplier.getSupplierName() != null) ? supplier.getSupplierName() : "" %></label></p>
    <p>
        Từ ngày: <label id="lblstartDate"><%= startDate != null ? startDate : "" %></label>
        &nbsp;đến ngày: <label id="lblendDate"><%= endDate != null ? endDate : "" %></label>
    </p>

    <table id="tblImportInvoiceList" name="tblImportInvoiceList" border="1" cellpadding="4" cellspacing="0">
        <thead>
            <tr>
                <th>STT</th>
                <th>Mã phiếu</th>
                <th>Nhân viên lập phiếu</th>
                <th>Ngày lập</th>
                <th>Tổng giá trị phiếu nhập</th>
                <th></th>
            </tr>
        </thead>
        <tbody>
            <% if (invoices != null && invoices.length > 0) {
                for (int i = startIndex; i < endIndex; i++) {
                    importInvoice = invoices[i];
            %>
                <tr>
                    <td><%= (i + 1) %></td>
                    <td>PN-<%= importInvoice.getId() %></td>
                    <td><%= importInvoice.getWarehouse() != null && importInvoice.getWarehouse().getFullName() != null ? importInvoice.getWarehouse().getFullName() : (importInvoice.getWarehouse() != null ? importInvoice.getWarehouse().getUsername() : "") %></td>
                    <td><%= importInvoice.getImportDate() != null ? sdf.format(importInvoice.getImportDate()) : "" %></td>
                    <td><%= df.format(importInvoice.getSubtotal()) %> VNĐ</td>
                    <td>
                        <a href="ImportInvoiceItemListView.jsp?importInvoiceId=<%= importInvoice.getId() %>">Xem</a>
                    </td>
                </tr>
            <%  }
            } else if (invoices != null) { %>
                <tr>
                    <td colspan="6">Không có phiếu nhập nào của nhà cung cấp này trong khoảng thời gian đã chọn.</td>
                </tr>
            <% } %>
        </tbody>
    </table>

    <% if (totalPages > 1 && supplier != null) { %>
        <p>
            Trang:
            <% for (int p = 1; p <= totalPages; p++) {
                if (p == currentPage) { %>
                    <b>[<%= p %>]</b>&nbsp;
                <% } else { %>
                    <a href="SupplierImportInvoiceView.jsp?supplierId=<%= supplier.getId() %>&page=<%= p %>"><%= p %></a>&nbsp;
                <% }
            } %>
        </p>
    <% } %>

    <p>
        <a href="SupplierStatisticsView.jsp?txtStartDate=<%= startDate != null ? startDate : "" %>&txtEndDate=<%= endDate != null ? endDate : "" %>" id="btnCancel" name="btnCancel"><button type="button">Quay lại</button></a>
    </p>
</body>
</html>
