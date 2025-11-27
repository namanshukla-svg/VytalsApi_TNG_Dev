page 62006 "SSD Sales Line2 API"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdSalesLineAPI';
    DelayedInsert = true;
    EntityName = 'psaleline2';
    EntitySetName = 'psalesline2';
    PageType = API;
    SourceTable = "Sales Line";
    SourceTableView = WHERE("Document Type"=FILTER(Order));
    ODataKeyFields = "Sales Line No.", crminsertflag, crmupdateflag;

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
