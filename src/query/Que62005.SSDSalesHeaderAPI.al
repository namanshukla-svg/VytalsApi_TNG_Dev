query 62005 "SSD Sales Header API"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    EntityName = 'qsalesheader';
    EntitySetName = 'qsalesheaders';
    QueryType = API;

    elements
    {
    dataitem(salesHeader;
    "Sales Header")
    {
    DataItemTableFilter = "Document Type"=const(Order);

    column(documentType;
    "Document Type")
    {
    }
    column(sellToCustomerNo;
    "Sell-to Customer No.")
    {
    }
    column(no;
    "No.")
    {
    }
    column(billToCustomerNo;
    "Bill-to Customer No.")
    {
    }
    column(billToName;
    "Bill-to Name")
    {
    }
    column(billToAddress;
    "Bill-to Address")
    {
    }
    column(billToCity;
    "Bill-to City")
    {
    }
    column(combineShipments;
    "Combine Shipments")
    {
    }
    column(shipToName;
    "Ship-to Name")
    {
    }
    column(shipToAddress;
    "Ship-to Address")
    {
    }
    column(orderDate;
    "Order Date")
    {
    }
    column(shipmentMethodCode;
    "Shipment Method Code")
    {
    }
    column(salespersonCode;
    "Salesperson Code")
    {
    }
    column(genBusPostingGroup;
    "Gen. Bus. Posting Group")
    {
    }
    column(transportMethod;
    "Transport Method")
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
    column(sellToCustomerName;
    "Sell-to Customer Name")
    {
    }
    column(sellToAddress;
    "Sell-to Address")
    {
    }
    column(documentDate;
    "Document Date")
    {
    }
    column(freight;
    Freight)
    {
    }
    filter(isCRMexception;
    isCRMexception)
    {
    }
    filter(documentSubtype;
    "Document Subtype")
    {
    }
    filter(mrpNo;
    "MRP No.")
    {
    }
    filter(crmRelease;
    crmRelease)
    {
    }
    }
    }
    trigger OnBeforeOpen()
    var
    begin
    end;
    var
}
