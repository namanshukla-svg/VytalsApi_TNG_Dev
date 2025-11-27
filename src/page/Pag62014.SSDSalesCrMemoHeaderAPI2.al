page 62014 "SSD Sales CrMemo Header API2"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdSalesCrMemoHeader';
    DelayedInsert = true;
    EntityName = 'psalescrmheader2';
    EntitySetName = 'psalescrmheaders2';
    PageType = API;
    SourceTable = "Sales Cr.Memo Header";
    ODataKeyFields = "No.";
    Permissions = tabledata "Sales Cr.Memo Header"=m;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(crminsertflag; Rec.crminsertflag)
                {
                    Caption = 'crminsertflag';
                }
                field(isCRMexception; Rec.isCRMexception)
                {
                    Caption = 'isCRMexception';
                }
            }
        }
    }
    trigger OnDeleteRecord(): Boolean begin
        error('Delete not allowed');
    end;
    trigger OnInsertRecord(BelowxRec: Boolean): Boolean begin
        Error('Insert not allowed');
    end;
    trigger OnModifyRecord(): Boolean begin
        Rec.Modify(false);
        exit(false);
    end;
}
