query 62012 "SSD Sales CrMemo Line Count"
{
    APIGroup = 'zav';
    APIPublisher = 'ssd';
    APIVersion = 'v2.0';
    EntityName = 'qscmlcounts';
    EntitySetName = 'qscmlcount';
    QueryType = API;

    elements
    {
    dataitem(salesCrMemoLine;
    "Sales Cr.Memo Line")
    {
    DataItemTableFilter = Type=filter(>0);

    filter(Document_No_;
    "Document No.")
    {
    }
    filter(crminsertflag;
    crminsertflag)
    {
    }
    column(LineNo)
    {
    Method = Count;
    }
    }
    }
}
