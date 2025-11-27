page 62020 "SSD Sales Forecast Line3"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdSalesForecastLine';
    DelayedInsert = true;
    EntityName = 'psalesforecastline3';
    EntitySetName = 'psalesforecastlines3';
    PageType = API;
    SourceTable = "SSD Sales Forecast Line";
    ODataKeyFields = "Forecast Name", "Item Code";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(ISUpdated; Rec.ISUpdated)
                {
                }
                field(itemCode; Rec."Item Code")
                {
                }
                field(forecastName; Rec."Forecast Name")
                {
                }
            }
        }
    }
}
