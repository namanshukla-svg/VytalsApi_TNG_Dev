query 62008 "SSD Sales Inv Lines"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    EntityName = 'qsalesinvline';
    EntitySetName = 'qsalesinvlines';
    QueryType = API;
    TopNumberOfRows = 1;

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
    column(salesLineNo;
    "Sales Line No.")
    {
    }
    column(crminsertflag;
    crminsertflag)
    {
    }
    column(isCRMexception;
    isCRMexception)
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
    trigger OnBeforeOpen()
    begin
    end;
}
