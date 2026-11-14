package model;

import java.util.Date;

public class ImportInvoice {
    private int id;
    private Date importDate;
    private double subtotal;
    private String note;
    private WarehouseStaff warehouse;
    private Supplier supplier;
    private ImportInvoiceDetail[] listimportID;

    public ImportInvoice() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Date getImportDate() {
        return importDate;
    }

    public void setImportDate(Date importDate) {
        this.importDate = importDate;
    }

    public double getSubtotal() {
        return subtotal;
    }

    public void setSubtotal(double subtotal) {
        this.subtotal = subtotal;
    }

    public String getNote() {
        return note;
    }

    public void setNote(String note) {
        this.note = note;
    }

    public WarehouseStaff getWarehouse() {
        return warehouse;
    }

    public void setWarehouse(WarehouseStaff warehouse) {
        this.warehouse = warehouse;
    }

    public Supplier getSupplier() {
        return supplier;
    }

    public void setSupplier(Supplier supplier) {
        this.supplier = supplier;
    }

    public ImportInvoiceDetail[] getListimportID() {
        return listimportID;
    }

    public void setListimportID(ImportInvoiceDetail[] listimportID) {
        this.listimportID = listimportID;
    }
}
