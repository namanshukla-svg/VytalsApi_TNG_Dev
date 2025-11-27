page 62000 "SSD Sales Header API"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdSalesHeader';
    DelayedInsert = true;
    EntityName = 'psaleheader';
    EntitySetName = 'psalesheader';
    PageType = API;
    SourceTable = "Sales Header";
    SourceTableView = WHERE("Document Type"=FILTER(Order));
    ODataKeyFields = "Document Type", "No.";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(isCRMexception; Rec.isCRMexception)
                {
                }
                field(exceptiondetail; Rec.exceptiondetail)
                {
                }
                field(documentType; Rec."Document Type")
                {
                }
                field(No; Rec."No.")
                {
                }
                field(crminsertflag; Rec.crminsertflag)
                {
                }
                field(crmRelease; Rec.crmRelease)
                {
                }
                field(crmupdateflag; Rec.crmupdateflag)
                {
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
    //Evaluate(DocumentTypeInt, Format(Rec."Document Type", 0, 9));
    end;
    var DocumentTypeInt: Integer;
}
