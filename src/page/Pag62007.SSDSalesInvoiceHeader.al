page 62007 "SSD Sales Invoice Header"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'ssdSalesInvoiceHeader';
    DelayedInsert = true;
    EntityName = 'psalesinvheader';
    EntitySetName = 'psalesinvheaders';
    PageType = API;
    SourceTable = "Sales Invoice Header";
    Permissions = tabledata "Sales Invoice Header"=m;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(internetAddress; ShippingInternetAddress)
                {
                }
                field(sellToCustomerNo; Rec."Sell-to Customer No.")
                {
                    Caption = 'Sell-to Customer No.';
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(billToCustomerNo; Rec."Bill-to Customer No.")
                {
                    Caption = 'Bill-to Customer No.';
                }
                field(billToName; Rec."Bill-to Name")
                {
                    Caption = 'Bill-to Name';
                }
                field(billToAddress; Rec."Bill-to Address")
                {
                    Caption = 'Bill-to Address';
                }
                field(billToCity; Rec."Bill-to City")
                {
                    Caption = 'Bill-to City';
                }
                field(shipToName; Rec."Ship-to Name")
                {
                    Caption = 'Ship-to Name';
                }
                field(shipToAddress; Rec."Ship-to Address")
                {
                    Caption = 'Ship-to Address';
                }
                field(shipToCity; Rec."Ship-to City")
                {
                    Caption = 'Ship-to City';
                }
                field(orderDate; Rec."Order Date")
                {
                    Caption = 'Order Date';
                }
                field(dueDate; Rec."Due Date")
                {
                    Caption = 'Due Date';
                }
                field(customerPostingGroup; Rec."Customer Posting Group")
                {
                    Caption = 'Customer Posting Group';
                }
                field(salespersonCode; Rec."Salesperson Code")
                {
                    Caption = 'Salesperson Code';
                }
                field(transportMethod; Rec."Transport Method")
                {
                    Caption = 'Transport Method';
                }
                field(sellToCustomerName; Rec."Sell-to Customer Name")
                {
                    Caption = 'Sell-to Customer Name';
                }
                field(sellToAddress; Rec."Sell-to Address")
                {
                    Caption = 'Sell-to Address';
                }
                field(sellToCity; Rec."Sell-to City")
                {
                    Caption = 'Sell-to City';
                }
                field(documentDate; Rec."Document Date")
                {
                    Caption = 'Document Date';
                }
                field(lrRRNo; Rec."LR/RR No.")
                {
                    Caption = 'LR/RR No.';
                }
                field(lrRRDate; Rec."LR/RR Date")
                {
                    Caption = 'LR/RR Date';
                }
                field(expectedDeliveryDate; Rec."Expected Delivery Date")
                {
                    Caption = 'Expected Delivery Date';
                }
                field(crminsertflag; Rec.crminsertflag)
                {
                    Caption = 'crminsertflag';
                }
                field(crmupdateflag; Rec.crmupdateflag)
                {
                    Caption = 'crmupdateflag';
                }
                field(isCRMexception; Rec.isCRMexception)
                {
                    Caption = 'isCRMexception';
                }
                field(exceptionDetail; Rec."exception detail")
                {
                    Caption = 'exception detail';
                }
                field(crmRelease; Rec.crmRelease)
                {
                    Caption = 'crmRelease';
                }
                field(shippingAgentCode; Rec."Shipping Agent Code")
                {
                    Caption = 'Shipping Agent Code';
                }
            }
        }
    }
    trigger OnAfterGetCurrRecord()
    begin
        ShippingInternetAddress:='';
        if Rec."Shipping Agent Code" <> '' then begin
            ShippingAgent.Get(Rec."Shipping Agent Code");
            ShippingInternetAddress:=ShippingAgent."Internet Address";
        end;
    end;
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
    var ShippingAgent: Record "Shipping Agent";
    ShippingInternetAddress: Text[250];
}
