query 62011 "SSD Sales Fore Line With Prod"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    EntityName = 'qsalesforecastlinewithprod';
    EntitySetName = 'qsalesforecastlinewithprods';
    QueryType = API;
    TopNumberOfRows = 1;

    elements
    {
    dataitem(ssdSalesForecastLine;
    "SSD Sales Forecast Line")
    {
    //Unit of measure missing
    column(salesDocumentNo;
    "Sales Document No.")
    {
    }
    column(customerCode;
    "Customer Code")
    {
    }
    column(itemCode;
    "Item Code")
    {
    }
    column(itemName;
    "Item Name")
    {
    }
    column(forecastName;
    "Forecast Name")
    {
    }
    column(stock;
    Stock)
    {
    }
    column(packSize;
    "Pack Size")
    {
    }
    filter(iscrmInserted;
    ISCRMInserted)
    {
    }
    filter(iscrmException;
    ISCRMException)
    {
    }
    filter(ISUpdated;
    ISUpdated)
    {
    }
    dataitem(Production_Forecast_Entry;
    "Production Forecast Entry")
    {
    DataItemLink = "Production Forecast Name"=ssdSalesForecastLine."Forecast Name", "Item No."=ssdSalesForecastLine."Item Code";

    column(expectedReceiptDate;
    "Expected Receipt Date")
    {
    }
    column(unitOfMeasureCode;
    "Unit of Measure Code")
    {
    }
    filter(Production_Forecast_Name;
    "Production Forecast Name")
    {
    }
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
    }
    }
    }
    trigger OnBeforeOpen()
    begin
    end;
}
