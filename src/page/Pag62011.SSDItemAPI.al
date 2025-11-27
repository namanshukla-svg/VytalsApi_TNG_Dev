page 62011 "SSD Item API"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdItemAPI';
    DelayedInsert = true;
    EntityName = 'pitems';
    EntitySetName = 'pitemss';
    PageType = API;
    SourceTable = Item;
    ODataKeyFields = "No.";
    Permissions = tabledata Item=RM;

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
                field(crmupdateflag; Rec.crmupdateflag)
                {
                    Caption = 'crmupdateflag';
                }
            }
        }
    }
}
