Codeunit 60525 "BCR Shopify Event Subscriber"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Shpfy Order Events", OnAfterCreateSalesHeader, '', false, false)]
    local procedure CopyShopifyOrderNo(OrderHeader: Record "Shpfy Order Header"; var SalesHeader: Record "Sales Header")
    var
        Customer: Record Customer;
    begin
        if SalesHeader."Document Type" <> SalesHeader."Document Type"::Order then
            exit;

        if OrderHeader."Shopify Order No." = '' then
            exit;

        if Customer.Get(SalesHeader."Sell-to Customer No.") then
            SalesHeader."Sell-to Customer Name" := Customer.Name;

        SalesHeader.SetBCRShopifyLabelStem();
        SalesHeader."External Document No." := CopyStr(OrderHeader."Shopify Order No.", 1, MaxStrLen(SalesHeader."External Document No."));
        SalesHeader.Modify(true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Shpfy Order Events", 'OnAfterProcessSalesDocument', '', false, false)]
    local procedure SetShopifyHeaderLocationAfterImport(var SalesHeader: Record "Sales Header"; OrderHeader: Record "Shpfy Order Header")
    var
        SalesLine: Record "Sales Line";
        Item: Record Item;
        CommonLocationCode: Code[10];
    begin
        if SalesHeader.IsTemporary() then
            exit;

        if SalesHeader."Document Type" <> SalesHeader."Document Type"::Order then
            exit;

        if (OrderHeader."Shopify Order No." = '') or (SalesHeader."Location Code" <> '') then
            exit;

        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        if not SalesLine.FindSet() then
            exit;

        repeat
            if not Item.Get(SalesLine."No.") then
                exit;

            if Item.Type = Item.Type::Inventory then begin
                if SalesLine."Location Code" = '' then
                    exit;

                if CommonLocationCode = '' then
                    CommonLocationCode := SalesLine."Location Code";

                if SalesLine."Location Code" <> CommonLocationCode then
                    exit;
            end;
        until SalesLine.Next() = 0;

        if CommonLocationCode = '' then
            exit;

        SalesHeader."Location Code" := CommonLocationCode;
        SalesHeader.Modify(false);
    end;
}
