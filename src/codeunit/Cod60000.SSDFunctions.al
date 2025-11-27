codeunit 60000 "SSD Functions"
{
    Permissions = tabledata "Production Forecast Entry" = RM;

    procedure UpdateForecast(inputkey: Text) ReturnValue: Text
    var
        SalesForecastLine: Record "SSD Sales Forecast Line";
        SSDJSonToken: JsonToken;
        SSDJsonObject: JsonObject;
        ForecastName: Text;
    begin
        ReturnValue := '';
        SSDJsonObject.ReadFrom(inputkey);
        if SSDJsonObject.Get('fname', SSDJSonToken) then ForecastName := SSDJSonToken.AsValue().AsText();
        SalesForecastLine.Reset();
        SalesForecastLine.SetRange("Forecast Name", ForecastName);
        if not SalesForecastLine.FindFirst() then ReturnValue := 'No Records Found';
        if SalesForecastLine.FindSet() then
            repeat
                SalesForecastLine.ISCRMInserted := true;
                SalesForecastLine.Modify();
                ReturnValue := 'Records Updated';
            until SalesForecastLine.Next() = 0;
        if ReturnValue = '' then ReturnValue := 'No Records Updated';
    end;

    procedure UpdateProductionForecast(inputkey: Text) ReturnValue: Text
    var
        ProdForecastEntry: Record "Production Forecast Entry";
        SSDJSonToken: JsonToken;
        SSDJsonObject: JsonObject;
        ForecastName: Text;
        ItemNo: Text;
        M: Integer;
        Y: Integer;
        SuggestedOrderDate: Date;
        Day: Integer;
    begin
        ReturnValue := '';
        Day := 01;
        SSDJsonObject.ReadFrom(inputkey);
        if SSDJsonObject.Get('pForecastName', SSDJSonToken) then ForecastName := SSDJSonToken.AsValue().AsText();
        if SSDJsonObject.Get('itemNo', SSDJSonToken) then ItemNo := SSDJSonToken.AsValue().AsText();
        if SSDJsonObject.Get('month', SSDJSonToken) then M := SSDJSonToken.AsValue().AsInteger();
        if SSDJsonObject.Get('year', SSDJSonToken) then Y := SSDJSonToken.AsValue().AsInteger();
        SuggestedOrderDate := DMY2Date(Day, M, Y);
        ProdForecastEntry.Reset();
        ProdForecastEntry.SetRange("Production Forecast Name", ForecastName);
        ProdForecastEntry.SetRange("Item No.", ItemNo);
        ProdForecastEntry.SetRange("Suggested Order Date", CalcDate('-CM', SuggestedOrderDate), CalcDate('CM', SuggestedOrderDate));
        if not ProdForecastEntry.FindFirst() then ReturnValue := 'No Records Found';
        if ProdForecastEntry.FindSet() then
            repeat
                ProdForecastEntry.ISCRMInserted := true;
                ProdForecastEntry.Modify();
                ReturnValue := 'Records Updated';
            until ProdForecastEntry.Next() = 0;
        if ReturnValue = '' then ReturnValue := 'No Records Updated';
    end;

    procedure UpdateProductionForecast2(inputkey: Text) ReturnValue: Text
    var
        ProdForecastEntry: Record "Production Forecast Entry";
        SSDJSonToken: JsonToken;
        SSDJsonObject: JsonObject;
        ForecastName: Text;
        ItemNo: Text;
        M: Integer;
        Y: Integer;
        SuggestedOrderDate: Date;
        Day: Integer;
    begin
        ReturnValue := '';
        Day := 01;
        SSDJsonObject.ReadFrom(inputkey);
        if SSDJsonObject.Get('pForecastName', SSDJSonToken) then ForecastName := SSDJSonToken.AsValue().AsText();
        if SSDJsonObject.Get('itemNo', SSDJSonToken) then ItemNo := SSDJSonToken.AsValue().AsText();
        if SSDJsonObject.Get('month', SSDJSonToken) then M := SSDJSonToken.AsValue().AsInteger();
        if SSDJsonObject.Get('year', SSDJSonToken) then Y := SSDJSonToken.AsValue().AsInteger();
        SuggestedOrderDate := DMY2Date(Day, M, Y);
        ProdForecastEntry.Reset();
        ProdForecastEntry.SetRange("Production Forecast Name", ForecastName);
        ProdForecastEntry.SetRange("Item No.", ItemNo);
        ProdForecastEntry.SetRange("Forecast Date", CalcDate('-CM', SuggestedOrderDate), CalcDate('CM', SuggestedOrderDate));
        if not ProdForecastEntry.FindFirst() then ReturnValue := 'No Records Found';
        if ProdForecastEntry.FindSet() then
            repeat
                ProdForecastEntry.ISCRMException := true;
                ProdForecastEntry.ExceptionDetails := '';
                ProdForecastEntry.Modify();
                ReturnValue := 'Records Updated';
            until ProdForecastEntry.Next() = 0;
        if ReturnValue = '' then ReturnValue := 'No Records Updated';
    end;

    procedure UpdateForecast2(inputkey: Text) ReturnValue: Text
    var
        SalesForecastLine: Record "SSD Sales Forecast Line";
        SSDJSonToken: JsonToken;
        SSDJsonObject: JsonObject;
        ForecastName: Text;
    begin
        ReturnValue := '';
        SSDJsonObject.ReadFrom(inputkey);
        if SSDJsonObject.Get('fname', SSDJSonToken) then ForecastName := SSDJSonToken.AsValue().AsText();
        SalesForecastLine.Reset();
        SalesForecastLine.SetRange("Forecast Name", ForecastName);
        if not SalesForecastLine.FindFirst() then ReturnValue := 'No Records Found';
        if SalesForecastLine.FindSet() then
            repeat
                SalesForecastLine.ISUpdated := false;
                SalesForecastLine.Modify();
                ReturnValue := 'Records Updated';
            until SalesForecastLine.Next() = 0;
        if ReturnValue = '' then ReturnValue := 'No Records Updated';
    end;

    procedure UpdateForecast3(inputkey: Text) ReturnValue: Text
    var
        SalesForecastLine: Record "SSD Sales Forecast Line";
        SSDJSonToken: JsonToken;
        SSDJsonObject: JsonObject;
        ForecastName: Text;
    begin
        ReturnValue := '';
        SSDJsonObject.ReadFrom(inputkey);
        if SSDJsonObject.Get('fname', SSDJSonToken) then ForecastName := SSDJSonToken.AsValue().AsText();
        SalesForecastLine.Reset();
        SalesForecastLine.SetRange("Forecast Name", ForecastName);
        if not SalesForecastLine.FindFirst() then ReturnValue := 'No Records Found';
        if SalesForecastLine.FindSet() then
            repeat
                SalesForecastLine.ISCRMException := false;
                SalesForecastLine.ExceptionDetails := '';
                SalesForecastLine.Modify();
                ReturnValue := 'Records Updated';
            until SalesForecastLine.Next() = 0;
        if ReturnValue = '' then ReturnValue := 'No Records Updated';
    end;
}
