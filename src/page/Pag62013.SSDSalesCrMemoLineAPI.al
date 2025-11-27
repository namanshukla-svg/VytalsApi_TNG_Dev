page 62013 "SSD Sales CrMemo Line API"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdSalesCrMemoLineAPI';
    DelayedInsert = true;
    EntityName = 'psalescrmemoline';
    EntitySetName = 'psalescrmemolines';
    PageType = API;
    SourceTable = "Sales Cr.Memo Line";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(sellToCustomerNo; Rec."Sell-to Customer No.")
                {
                    Caption = 'Sell-to Customer No.';
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                }
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                }
                field(unitPrice; Rec."Unit Price")
                {
                    Caption = 'Unit Price';
                }
                field(amount; Rec.Amount)
                {
                    Caption = 'Amount';
                }
                field(genProdPostingGroup; Rec."Gen. Prod. Posting Group")
                {
                    Caption = 'Gen. Prod. Posting Group';
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                }
                field(itemCategoryCode; Rec."Item Category Code")
                {
                    Caption = 'Item Category Code';
                }
                field(amountIncludingVAT; Rec."Amount Including VAT")
                {
                    Caption = 'Amount Including VAT';
                }
                field(crminsertflag; Rec.crminsertflag)
                {
                    Caption = 'crminsertflag';
                }
                field(isCRMexception; Rec.isCRMexception)
                {
                    Caption = 'isCRMexception';
                }
                field(exceptionDetail; Rec."exception detail")
                {
                    Caption = 'exception detail';
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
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
        Error('Modify not allowed');
    end;
}
