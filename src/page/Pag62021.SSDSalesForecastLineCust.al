page 62021 "SSD Sales Forecast LineCust"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdSalesForecastLine';
    DelayedInsert = true;
    EntityName = 'psalescustforecastline';
    EntitySetName = 'psalescustforecastlines';
    PageType = API;
    SourceTable = "SSD Sales Forecast Line";
    ODataKeyFields = "Customer Code";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(iscrmException; Rec.ISCRMException)
                {
                    Caption = 'ISCRMException';
                }
                field(itemCode; Rec."Item Code")
                {
                    Caption = 'Item Code';
                }
                field(customerCode; Rec."Customer Code")
                {
                    Caption = 'Customer Code';
                }
            }
        }
    }
}
