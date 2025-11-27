query 62009 "SSD SILSIH"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    EntityName = 'qsilsih';
    EntitySetName = 'qsilsihs';
    QueryType = API;

    elements
    {
    dataitem(salesInvoiceLine;
    "Sales Invoice Line")
    {
    column(documentNo;
    "Document No.")
    {
    }
    column(lineNo;
    "Line No.")
    {
    }
    column(no;
    "No.")
    {
    }
    column(shipmentDate;
    "Shipment Date")
    {
    }
    column(description;
    Description)
    {
    }
    column(description2;
    "Description 2")
    {
    }
    column(quantity;
    Quantity)
    {
    }
    column(unitPrice;
    "Unit Price")
    {
    }
    column(amount;
    Amount)
    {
    }
    column(genProdPostingGroup;
    "Gen. Prod. Posting Group")
    {
    }
    column(lineAmount;
    "Line Amount")
    {
    }
    column(unitOfMeasureCode;
    "Unit of Measure Code")
    {
    }
    column(postingDate;
    "Posting Date")
    {
    }
    // column(itemCategoryCode; "Item Category Code")
    // {
    // }
    column(crminsertflag;
    crminsertflag)
    {
    }
    column(isCRMexception;
    isCRMexception)
    {
    }
    dataitem(salesInvoiceHeader;
    "Sales Invoice Header")
    {
    DataItemLink = "No."=salesInvoiceLine."Document No.";

    filter(hcrminsertflag;
    crminsertflag)
    {
    }
    dataitem(Item_Category;
    "Item Category")
    {
    DataItemLink = code=salesInvoiceLine."Item Category Code";

    column(itemCategoryCode;
    "Parent Category")
    {
    }
    column(productGroupCode;
    "Code")
    {
    }
    }
    }
    }
    }
    trigger OnBeforeOpen()
    begin
    end;
}
