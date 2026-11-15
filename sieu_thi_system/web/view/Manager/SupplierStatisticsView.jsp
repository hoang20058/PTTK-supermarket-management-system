<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="dao.SupplierStatDAO,model.Supplier,model.SupplierStat,java.text.DecimalFormat"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thống kê nhà cung cấp</title>
</head>
<%
    // =========================================================================
    // 1. THUỘC TÍNH ĐỐI TƯỢNG ẨN (Theo Class Diagram: SupplierStatisticsView.jsp)
    //    - supplier : Supplier
    // =========================================================================
    request.setCharacterEncoding("UTF-8");
    Supplier supplier = null;
    SupplierStat[] list = null;
%>
<%
    // =========================================================================
    // 2. XỬ LÝ NGHIỆP VỤ TRONG TRANG (Theo Sequence Diagram: SupplierStatisticsView -> SupplierStatDAO)
    //    - Nhận khoảng thời gian txtStartDate, txtEndDate
    //    - Gọi SupplierStatDAO.getSupplierbyPeriod(startDate, endDate) trả về SupplierStat[]
    // =========================================================================
    String startDate = request.getParameter("txtStartDate");
    String endDate = request.getParameter("txtEndDate");
    String btnStat = request.getParameter("btnStat");
    String errorMsg = null;

    if (btnStat != null || (startDate != null && endDate != null)) {
        java.time.LocalDate today = java.time.LocalDate.now();
        if (startDate == null || startDate.trim().isEmpty()) {
            startDate = today.withDayOfMonth(1).toString();
        } else {
            startDate = startDate.trim();
        }
        if (endDate == null || endDate.trim().isEmpty()) {
            endDate = today.toString();
        } else {
            endDate = endDate.trim();
        }

        if (startDate.compareTo(endDate) > 0) {
            errorMsg = "Khoảng thời gian không hợp lệ";
        } else {
            SupplierStatDAO dao = new SupplierStatDAO();
            list = dao.getSupplierbyPeriod(startDate, endDate);
            session.setAttribute("supplierStatList", list);
            session.setAttribute("statStartDate", startDate);
            session.setAttribute("statEndDate", endDate);
        }
    }
%>
<%
    // =========================================================================
    // 3. XỬ LÝ PHÂN TRANG & ĐỊNH DẠNG HIỂN THỊ (10 dòng / trang)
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
    int totalItems = (list != null) ? list.length : 0;
    int totalPages = (int) Math.ceil((double) totalItems / pageSize);
    if (currentPage < 1) currentPage = 1;
    if (totalPages > 0 && currentPage > totalPages) currentPage = totalPages;
    int startIndex = (currentPage - 1) * pageSize;
    int endIndex = Math.min(startIndex + pageSize, totalItems);

    DecimalFormat df = new DecimalFormat("#,##0.##");
%>
<body>
    <h2>Thống kê nhà cung cấp</h2>

    <!-- Thành phần giao diện: -txtStartDate : text, -txtEndDate : text, -btnStat : submit -->
    <form method="GET" action="SupplierStatisticsView.jsp">
        <span>Ngày bắt đầu:</span>
        <input type="text" id="txtStartDate" name="txtStartDate" value="<%= startDate != null ? startDate : "" %>" placeholder="2026-02-02" />
        <span>Ngày kết thúc:</span>
        <input type="text" id="txtEndDate" name="txtEndDate" value="<%= endDate != null ? endDate : "" %>" placeholder="2026-05-05" />
        <input type="submit" id="btnStat" name="btnStat" value="Thống kê" />
    </form>

    <br>

    <!-- Thành phần giao diện: -tblSupplierList : Table -->
    <table id="tblSupplierList" name="tblSupplierList" border="1" cellpadding="4" cellspacing="0">
        <thead>
            <tr>
                <th>Mã nhà cung cấp</th>
                <th>Tên nhà cung cấp</th>
                <th>Tổng phiếu nhập hàng</th>
                <th>Tổng giá trị nhập</th>
                <th></th>
            </tr>
        </thead>
        <tbody>
            <% if (errorMsg != null) { %>
                <tr>
                    <td colspan="5"><%= errorMsg %></td>
                </tr>
            <% } else if (list != null) {
                if (list.length > 0) {
                    for (int i = startIndex; i < endIndex; i++) {
                        SupplierStat s = list[i];
                        supplier = s;
            %>
                <tr>
                    <td><%= supplier.getSupplierCode() != null ? supplier.getSupplierCode() : "" %></td>
                    <td><%= supplier.getSupplierName() != null ? supplier.getSupplierName() : "" %></td>
                    <td><%= s.getTotalInvoiceCount() %></td>
                    <td><%= df.format(s.getImportRevenue()) %> VNĐ</td>
                    <td>
                        <a href="SupplierImportInvoiceView.jsp?supplierId=<%= supplier.getId() %>">Xem</a>
                    </td>
                </tr>
            <%      }
                } else { %>
                <tr>
                    <td colspan="5">Không có thông tin</td>
                </tr>
            <%  }
            } %>
        </tbody>
    </table>

    <% if (totalPages > 1) { %>
        <p>
            Trang:
            <% for (int p = 1; p <= totalPages; p++) {
                if (p == currentPage) { %>
                    <b>[<%= p %>]</b>&nbsp;
                <% } else { %>
                    <a href="SupplierStatisticsView.jsp?txtStartDate=<%= startDate != null ? startDate : "" %>&txtEndDate=<%= endDate != null ? endDate : "" %>&page=<%= p %>"><%= p %></a>&nbsp;
                <% }
            } %>
        </p>
    <% } %>

    <!-- Thành phần giao diện: -btnCancel : link -->
    <p>
        <a href="StatisticsView.jsp" id="btnCancel" name="btnCancel"><button type="button">Quay lại</button></a>
    </p>
</body>
</html>
