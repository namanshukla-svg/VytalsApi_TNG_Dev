page 62003 "SSD Distributor Lines"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdDistributorLines';
    DelayedInsert = true;
    EntityName = 'distline';
    EntitySetName = 'distlines';
    PageType = API;
    SourceTable = "SSD Distributor Line";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(mrpNo; Rec."MRP No")
                {
                }
                field(forecastName; Rec."Forecast Name")
                {
                }
                field(spOrderNo; Rec."SP Order No.")
                {
                }
                field(suggestedQuantity; Rec."Suggested Quantity")
                {
                }
                field(quantity; Rec.Quantity)
                {
                }
                field(month; Rec.Month)
                {
                }
                field(itemCode; Rec."Item Code")
                {
                }
                field(requiredReceiptDate; Rec."Required Receipt Date")
                {
                }
                field(suggestedReceiptDate; Rec."Suggested Receipt Date")
                {
                }
                field(spPrice; Rec."SP Price")
                {
                }
                field(stock; Rec.Stock)
                {
                }
                field(updated; Rec.Updated)
                {
                }
                field(createSalesOrder; Rec."Create Sales Order")
                {
                }
                field(salesLineNo; Rec."Sales Line No.")
                {
                }
                field(spRemarks; Rec."SP Remarks")
                {
                }
                field(createdDateTime; Rec."Created Date Time")
                {
                }
                field(mailSent; Rec."Mail Sent")
                {
                }
                field(systemId; Rec.SystemId)
                {
                }
            }
        }
    }
}
