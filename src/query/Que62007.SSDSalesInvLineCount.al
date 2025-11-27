query 62007 "SSD Sales Inv. Line Count"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    EntityName = 'qsilcounts';
    EntitySetName = 'qsilcount';
    QueryType = API;

    elements
    {
    dataitem(salesInvoiceLine;
    "Sales Invoice Line")
    {
    DataItemTableFilter = Type=filter(>0);

    filter(Document_No_;
    "Document No.")
    {
    }
    filter(crminsertflag;
    crminsertflag)
    {
    }
    column(LineNo)
    {
    Method = Count;
    }
    }
    }
    trigger OnBeforeOpen()
    begin
    end;
}
