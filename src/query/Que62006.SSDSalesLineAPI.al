query 62006 "SSD Sales Line API"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    EntityName = 'qsalesline';
    EntitySetName = 'qsaleslines';
    QueryType = API;

    elements
    {
    dataitem(salesLine;
    "Sales Line")
    {
    DataItemTableFilter = "Document Type"=const(Order);

    column(documentType;
    "Document Type")
    {
    }
    column(Sell_to_Customer_No_;
    "Sell-to Customer No.")
    {
    }
    column(Document_No_;
    "Document No.")
    {
    }
    column(Line_No_;
    "Line No.")
    {
    }
    column(No_;
    "No.")
    {
    }
    column(Shipment_Date;
    "Shipment Date")
    {
    }
    column(Description;
    Description)
    {
    }
    column(Description_2;
    "Description 2")
    {
    }
    column(Quantity;
    Quantity)
    {
    }
    column(Qty__to_Invoice;
    "Qty. to Invoice")
    {
    }
    column(Amount;
    Amount)
    {
    }
    column(Bill_to_Customer_No_;
    "Bill-to Customer No.")
    {
    }
    column(Unit_of_Measure_Code;
    "Unit of Measure Code")
    {
    }
    //column(Item_Category_Code; "Item Category Code") { }
    //column(Item_Category_Code2; "Item Category Code") { }
    column(Shipping_Time;
    "Shipping Time")
    {
    }
    column(Planned_Delivery_Date;
    "Planned Delivery Date")
    {
    }
    column(Planned_Shipment_Date;
    "Planned Shipment Date")
    {
    }
    column(AmountIncludingTax;
    Amount)
    {
    }
    column(AmountToCustomer;
    Amount)
    {
    }
    column(Short_Close;
    "Short Close")
    {
    }
    column(Short_Close_Qty_;
    "Short Close Qty.")
    {
    }
    column(Quantity_Shipped;
    "Quantity Shipped")
    {
    }
    column(Month;
    Month)
    {
    }
    column(crminsertflag;
    crminsertflag)
    {
    }
    column(crmupdateflag;
    crmupdateflag)
    {
    }
    column(Remarks;
    Remarks)
    {
    }
    column(MRP_No_;
    "MRP No.")
    {
    }
    column(Sales_Line_No_;
    "Sales Line No.")
    {
    }
    filter(isCRMexception;
    isCRMexception)
    {
    }
    dataitem(Item_Category;
    "Item Category")
    {
    DataItemLink = code=salesLine."Item Category Code";

    column(Item_Category_Code;
    "Parent Category")
    {
    }
    column(Item_Category_Code2;
    "Code")
    {
    }
    }
    }
    }
    trigger OnBeforeOpen()
    begin
    end;
}
