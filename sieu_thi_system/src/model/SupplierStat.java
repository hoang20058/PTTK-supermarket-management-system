package model;

public class SupplierStat extends Supplier {
    private int totalInvoiceCount;
    private double importRevenue;

    public SupplierStat() {
    }

    public int getTotalInvoiceCount() {
        return totalInvoiceCount;
    }

    public void setTotalInvoiceCount(int totalInvoiceCount) {
        this.totalInvoiceCount = totalInvoiceCount;
    }

    public double getImportRevenue() {
        return importRevenue;
    }

    public void setImportRevenue(double importRevenue) {
        this.importRevenue = importRevenue;
    }
}
