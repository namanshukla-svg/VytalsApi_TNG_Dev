page 62010 "SSD Sales Invoice Line3"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdSalesInvoiceLine';
    DelayedInsert = true;
    EntityName = 'psalesinvline3';
    EntitySetName = 'psalesinvlines3';
    PageType = API;
    SourceTable = "Sales Invoice Line";
    ODataKeyFields = "Document No.", "No.";
    Permissions = tabledata "Sales Invoice Line"=M;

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
                field(exceptiondetail; Rec.exceptiondetail)
                {
                    Caption = 'exceptiondetail';
                }
            }
        }
    }
    trigger OnModifyRecord(): Boolean begin
        Rec.Modify(false);
        exit(false);
    end;
}
