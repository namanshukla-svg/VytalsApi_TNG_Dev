query 62010 "SSD Items"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    EntityName = 'qitem';
    EntitySetName = 'qitem';
    QueryType = API;

    elements
    {
        dataitem(item; Item)
        {

            column(no;
            "No.")
            {
            }
            column(description;
            Description)
            {
            }
            column(description2;
            "Description 2")
            {
            }
            column(description3;
            "Description 3")
            {
            }
            column(baseUnitOfMeasure;
            "Base Unit of Measure")
            {
            }
            column(grossWeight;
            "Gross Weight")
            {
            }
            column(netWeight;
            "Net Weight")
            {
            }
            column(genProdPostingGroup;
            "Gen. Prod. Posting Group")
            {
            }
            // column(sqMeter; "SQ. Meter")
            // {
            // }

            column(leadTimeInDays;
            "Lead time in days")
            {
            }
            column(packSize;
            "Pack Size")
            {
            }
            column(blocked;
            Blocked)
            {
            }
            // column(ProductGroupCode; "Item Category Code")
            // {
            // }
            column(expirationCalculation;
            "Expiration Calculation")
            {
            }
            column(crminsertflag;
            crminsertflag)
            {
            }
            column(crmupdateflag;
            crmupdateflag)
            {
            }
            column(isCRMexception;
            isCRMexception)
            {
            }
            column(minimumOrderQuantity;
            "Minimum Order Quantity")
            {
            }
            column(maximumOrderQuantity;
            "Maximum Order Quantity")
            {
            }
            column(procurementCategory;
            "Procurement Category")
            {
            }
            column(exceptionDetail;
            exceptionDetail)
            {
            }
            column(tempProductID;
            "Temp Product ID")
            {
            }
            column(unitCost;
            "Unit Cost")
            {
            }
            dataitem(Item_Category;
            "Item Category")
            {
                DataItemLink = code = item."Item Category Code";
                SqlJoinType = LeftOuterJoin;

                column(itemCategoryCode;
                "Parent Category")
                {
                }
                column(productGroupCode;
                "Code")
                {
                }
            }
        }
    }
    trigger OnBeforeOpen()
    begin
    end;
}
