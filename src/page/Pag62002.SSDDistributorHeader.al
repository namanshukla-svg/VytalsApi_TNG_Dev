page 62002 "SSD Distributor Header"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdDistributorHeader';
    DelayedInsert = true;
    EntityName = 'distheader';
    EntitySetName = 'distheaders';
    PageType = API;
    SourceTable = "SSD Distributor Header";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(mrpNo; Rec."MRP No.")
                {
                }
                field(serialNo; Rec."Serial No.")
                {
                }
                field(customerCode; Rec."Customer Code")
                {
                }
                field(updated; Rec.Updated)
                {
                }
                field(errorText; Rec."Error Text")
                {
                }
                field(systemId; Rec.SystemId)
                {
                }
            }
        }
    }
}
