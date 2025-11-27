query 62013 "SSD Prod. Forecast Line API2"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    EntityName = 'qprodforcastentryy';
    EntitySetName = 'qprodforcastentry2';
    QueryType = API;
    TopNumberOfRows = 1;

    elements
    {
    dataitem(Production_Forecast_Entry;
    "Production Forecast Entry")
    {
    column(Suggested_Order_Date;
    "Suggested Order Date")
    {
    }
    filter(Item_No_;
    "Item No.")
    {
    }
    filter(Production_Forecast_Name;
    "Production Forecast Name")
    {
    }
    filter(ISCRMException;
    ISCRMException)
    {
    }
    filter(ISCRMInserted;
    ISCRMInserted)
    {
    }
    }
    }
    trigger OnBeforeOpen()
    begin
    end;
}
