page 62004 "SSD Sales Price API"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdSalesPrice';
    DelayedInsert = true;
    EntityName = 'psaleprice';
    EntitySetName = 'psaleprices';
    PageType = API;
    SourceTable = "Sales Price";
    ODataKeyFields = "Sales Type", "Sales Code", "Item No.", "Starting Date", "Ending Date";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(salesType; Rec."Sales Type")
                {
                    Caption = 'Sales Type';
                }
                field(salesCode; Rec."Sales Code")
                {
                    Caption = 'Sales Code';
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                }
                field(startingDate; Rec."Starting Date")
                {
                    Caption = 'Starting Date';
                }
                field(endingDate; Rec."Ending Date")
                {
                    Caption = 'Ending Date';
                }
                field(currencyCode; Rec."Currency Code")
                {
                    Caption = 'Currency Code';
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                }
                field(minimumQuantity; Rec."Minimum Quantity")
                {
                    Caption = 'Minimum Quantity';
                }
                field(unitPrice; Rec."Unit Price")
                {
                    Caption = 'Unit Price';
                }
                field(priceIncludesVAT; Rec."Price Includes VAT")
                {
                    Caption = 'Price Includes VAT';
                }
                field(allowInvoiceDisc; Rec."Allow Invoice Disc.")
                {
                    Caption = 'Allow Invoice Disc.';
                }
                field(vatBusPostingGrPrice; Rec."VAT Bus. Posting Gr. (Price)")
                {
                    Caption = 'VAT Bus. Posting Gr. (Price)';
                }
                field(allowLineDisc; Rec."Allow Line Disc.")
                {
                    Caption = 'Allow Line Disc.';
                }
                field(priceInclusiveOfTax; Rec."Price Inclusive of Tax")
                {
                    Caption = 'Price Inclusive of Tax';
                }
                field(creditNote; Rec."Credit Note")
                {
                    Caption = 'Credit Note';
                }
                field(mslQty; Rec."MSL Qty")
                {
                    Caption = 'MSL Qty';
                }
                field(rolQty; Rec."ROL Qty")
                {
                    Caption = 'ROL Qty';
                }
                field(remarks; Rec.Remarks)
                {
                    Caption = 'Remarks';
                }
                field(specialPrice; Rec."Special Price")
                {
                    Caption = 'Special Price';
                }
                field(unitPriceAsPerCRM; Rec."Unit Price As Per CRM")
                {
                    Caption = 'Unit Price As Per CRM';
                }
            }
        }
    }
}
