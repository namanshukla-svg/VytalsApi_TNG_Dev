page 62009 "SSD Sales Invoice Line2"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdSalesInvoiceLine';
    DelayedInsert = true;
    EntityName = 'psalesinvline2';
    EntitySetName = 'psalesinvlines2';
    PageType = API;
    SourceTable = "Sales Invoice Line";
    ODataKeyFields = "Document No.", "Line No.";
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
