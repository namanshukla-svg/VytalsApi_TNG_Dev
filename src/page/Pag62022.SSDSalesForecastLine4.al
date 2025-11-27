page 62022 "SSD Sales Forecast Line4"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdSalesForecastLine';
    DelayedInsert = true;
    EntityName = 'psalesforecastline4';
    EntitySetName = 'psalesforecastlines4';
    PageType = API;
    SourceTable = "SSD Sales Forecast Line";
    ODataKeyFields = "Forecast Name";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(ISCRMInserted; Rec.ISCRMInserted)
                {
                    Caption = 'ISCRMInserted';
                }
                field(forecastName; Rec."Forecast Name")
                {
                    Caption = 'Forecast Name';
                }
                field(itemCode; Rec."Item Code")
                {
                    Caption = 'Item Code';
                }
                field(iscrmException; Rec.ISCRMException)
                {
                    Caption = 'ISCRMException';
                }
                field(exceptionDetails; Rec.ExceptionDetails)
                {
                    Caption = 'ExceptionDetails';
                }
            }
        }
    }
}
