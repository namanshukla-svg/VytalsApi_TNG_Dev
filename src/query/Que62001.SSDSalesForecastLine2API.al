query 62001 "SSD Sales Forecast Line2 API"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    EntityName = 'qsalesforcastline2';
    EntitySetName = 'qsalesforcastlines2';
    QueryType = API;
    TopNumberOfRows = 1;
    OrderBy = ascending(Item_Code);

    elements
    {
    dataitem(ssdSalesForecastLine;
    "SSD Sales Forecast Line")
    {
    column(Item_Code;
    "Item Code")
    {
    }
    filter(Forecast_Name;
    "Forecast Name")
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
    filter(ISUpdated;
    ISUpdated)
    {
    }
    }
    }
    trigger OnBeforeOpen()
    begin
    end;
}
