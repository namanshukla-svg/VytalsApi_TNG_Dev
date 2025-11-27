page 62017 "SSD Production Forecast Entry"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdProductionForecastEntry';
    DelayedInsert = true;
    EntityName = 'pproductionforecastentry';
    EntitySetName = 'pproductionforecastentrys';
    PageType = API;
    SourceTable = "Production Forecast Entry";
    ODataKeyFields = "Item No.", "Production Forecast Name", "Suggested Order Date";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(iscrmInserted; Rec.ISCRMInserted)
                {
                    Caption = 'ISCRMInserted';
                }
                field(iscrmException; Rec.ISCRMException)
                {
                    Caption = 'ISCRMException';
                }
                field(exceptionDetails; Rec.ExceptionDetails)
                {
                    Caption = 'ExceptionDetails';
                }
                field(suggestedOrderDate_Month; M)
                {
                    Caption = 'Suggested Order Date_Month';
                }
                field(suggestedOrderDate_Year; Y)
                {
                    Caption = 'Suggested Order Date_year';
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                }
                field(suggestedOrderDate; Rec."Suggested Order Date")
                {
                    Caption = 'Suggested Order Date';
                }
                field(productionForecastName; Rec."Production Forecast Name")
                {
                    Caption = 'Production Forecast Name';
                }
            }
        }
    }
    var M: Integer;
    Y: Integer;
    FirstDate: Date;
    LastDate: Date;
    trigger OnAfterGetCurrRecord()
    begin
        Clear(M);
        Clear(Y);
        M:=Date2DMY(Rec."Suggested Order Date", 2);
        Y:=Date2DMY(Rec."Suggested Order Date", 3);
    end;
    trigger OnOpenPage()
    begin
    end;
}
