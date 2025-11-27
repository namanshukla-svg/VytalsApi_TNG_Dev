page 62015 "SSD Sales CrMemo Line2"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'SalesCrMemoLine';
    DelayedInsert = true;
    EntityName = 'psalescrmline2';
    EntitySetName = 'psalescrmlines2';
    PageType = API;
    SourceTable = "Sales Cr.Memo Line";
    ODataKeyFields = "Document No.", "Line No.";
    Permissions = tabledata "Sales Cr.Memo Line"=m;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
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
    trigger OnModifyRecord(): Boolean begin
        Rec.Modify(false);
        exit(false);
    end;
}
