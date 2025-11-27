query 62002 "SSD Prod. Forecast Line API"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    EntityName = 'qprodforcastent';
    EntitySetName = 'qprodforcastentry';
    QueryType = API;
    TopNumberOfRows = 1;

    elements
    {
    dataitem(Production_Forecast_Entry;
    "Production Forecast Entry")
    {
    column(Suggested_Month;
    "Suggested Order Date")
    {
    Method = Month;
    }
    column(Suggested_Year;
    "Suggested Order Date")
    {
    Method = Year;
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
