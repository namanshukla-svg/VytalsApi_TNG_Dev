query 62004 "SSD Sales Line Count API"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    EntityName = 'qsalescount';
    EntitySetName = 'qsaleslinecount';
    QueryType = API;
    TopNumberOfRows = 1;

    elements
    {
    dataitem(salesLine;
    "Sales Line")
    {
    DataItemTableFilter = "Document Type"=const(Order);

    column(LineNo)
    {
    Method = Count;
    }
    filter(Document_No_;
    "Document No.")
    {
    }
    }
    }
    trigger OnBeforeOpen()
    begin
    end;
}
