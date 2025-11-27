page 62016 "SSD Sales Forecast Line"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdSalesForecastLine';
    DelayedInsert = true;
    EntityName = 'psalesforecastline';
    EntitySetName = 'psalesforecastlines';
    PageType = API;
    SourceTable = "SSD Sales Forecast Line";
    ODataKeyFields = "Customer Code", "Item Code";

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
