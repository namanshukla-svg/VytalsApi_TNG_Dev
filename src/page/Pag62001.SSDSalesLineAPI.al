page 62001 "SSD Sales Line API"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdSalesLineAPI';
    DelayedInsert = true;
    EntityName = 'psaleline';
    EntitySetName = 'psalesline';
    PageType = API;
    SourceTable = "Sales Line";
    SourceTableView = WHERE("Document Type"=FILTER(Order));
    ODataKeyFields = "Document Type", "Document No.", "Line No.";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(crmupdateflag; Rec.crmupdateflag)
                {
                }
                field(isCRMexception; Rec.isCRMexception)
                {
                }
                field(SystemId; Rec.SystemId)
                {
                }
                field(documentType; Rec."Document Type")
                {
                }
                field(DocumentNo; Rec."Document No.")
                {
                }
                field(LineNo; Rec."Line No.")
                {
                }
                field(ismrpexception; Rec.Ismrpexception)
                {
                }
                field(exceptiondetail; Rec.exceptiondetail)
                {
                }
                field(crminsertflag; Rec.crminsertflag)
                {
                }
                field(salesLineNo; Rec."Sales Line No.")
                {
                }
                field(no; Rec."No.")
                {
                }
            }
        }
    }
}
