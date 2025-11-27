query 62003 "SSD Dealer Order Qty API"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    EntityName = 'qdealerorderquantity';
    EntitySetName = 'qdealerorderqty';
    QueryType = API;
    TopNumberOfRows = 1;

    elements
    {
    dataitem(Production_Forecast_Entry;
    "Production Forecast Entry")
    {
    column(Actual_Dealers_PO_Qty;
    "Actual Dealers PO Qty")
    {
    Method = Sum;
    }
    column(Item_No_;
    "Item No.")
    {
    }
    // column(SSD_SuggestedMonth; SSDSuggestedMonth)
    // {
    //     Method = Count;
    // }
    column(Suggested_Year;
    "Suggested Order Date")
    {
    Method = Year;
    }
    column(Suggested_Month;
    "Suggested Order Date")
    {
    Method = Month;
    }
    column(PeriodFilter;
    "Suggested Order Date")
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
    var SSDSuggestedMonth: Integer;
    SSDSuggestedYear: Integer;
    StartDate: Date;
    EndDate: Date;
    trigger OnBeforeOpen()
    begin
    // if (SSDSuggestedMonth <> 0) and (SSDSuggestedYear <> 0) then begin
    //     StartDate := DMY2Date(1, SSDSuggestedMonth, SSDSuggestedYear);
    //     EndDate := CalcDate('CM', StartDate);
    //     CurrQuery.SetRange(PeriodFilter, 20230401D, Today);
    // end;
    end;
}
