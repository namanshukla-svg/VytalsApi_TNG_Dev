query 62000 "SSD Sales Forecast Line API"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    EntityName = 'qsalesforcastline';
    EntitySetName = 'qsalesforcastlines';
    QueryType = API;
    TopNumberOfRows = 1;
    OrderBy = ascending(Sales_Document_No_);

    elements
    {
    dataitem(ssdSalesForecastLine;
    "SSD Sales Forecast Line")
    {
    column(Forecast_Name;
    "Forecast Name")
    {
    }
    column(Customer_Code;
    "Customer Code")
    {
    }
    column(Sales_Document_No_;
    "Sales Document No.")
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
