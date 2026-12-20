codeunit 60526 "BCR Shopify Label Copy"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesShptHeaderInsert', '', false, false)]
    local procedure SetShopifyLabelStemBeforeShipmentInsert(var SalesShptHeader: Record "Sales Shipment Header"; SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; var IsHandled: Boolean; var TempWhseRcptHeader: Record "Warehouse Receipt Header" temporary; WhseReceive: Boolean; var TempWhseShptHeader: Record "Warehouse Shipment Header" temporary; WhseShip: Boolean; InvtPickPutaway: Boolean)
    begin
        if (SalesHeader."Document Type" <> SalesHeader."Document Type"::Order) or (SalesHeader."Shpfy Order No." = '') then
            exit;

        SalesHeader.SetBCRShopifyLabelStem();
        SalesShptHeader."BCR Shopify Label Stem" := SalesHeader."BCR Shopify Label Stem";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterSalesShptHeaderInsert', '', false, false)]
    local procedure BCROnAfterSalesShptHeaderInsert(var SalesShipmentHeader: Record "Sales Shipment Header"; SalesHeader: Record "Sales Header"; SuppressCommit: Boolean; WhseShip: Boolean; WhseReceive: Boolean; var TempWhseShptHeader: Record "Warehouse Shipment Header"; var TempWhseRcptHeader: Record "Warehouse Receipt Header"; PreviewMode: Boolean)
    var
        SourceAttachment: Record "Document Attachment";
        TargetAttachment: Record "Document Attachment";
        LabelBlob: Codeunit "Temp Blob";
        ShipmentRef: RecordRef;
        LabelStream: InStream;
    begin
        if PreviewMode or SalesShipmentHeader.IsTemporary() then
            exit;

        if (SalesHeader."Document Type" <> SalesHeader."Document Type"::Order) or (SalesHeader."Shpfy Order No." = '') then
            exit;

        SalesHeader.SetBCRShopifyLabelStem();
        SourceAttachment.SetRange("Table ID", Database::"Sales Header");
        SourceAttachment.SetRange("Document Type", SourceAttachment."Document Type"::Order);
        SourceAttachment.SetRange("No.", SalesHeader."No.");
        SourceAttachment.SetRange("Line No.", 0);
        SourceAttachment.SetRange("File Name", SalesHeader."BCR Shopify Label Stem");
        SourceAttachment.SetRange("File Extension", 'pdf');
        if not SourceAttachment.FindFirst() then
            exit;

        TargetAttachment.SetRange("Table ID", Database::"Sales Shipment Header");
        TargetAttachment.SetRange("No.", SalesShipmentHeader."No.");
        TargetAttachment.SetRange("Line No.", 0);
        TargetAttachment.SetRange("File Name", SourceAttachment."File Name");
        TargetAttachment.SetRange("File Extension", SourceAttachment."File Extension");
        if not TargetAttachment.IsEmpty() then
            exit;

        SourceAttachment.GetAsTempBlob(LabelBlob);
        LabelBlob.CreateInStream(LabelStream);
        ShipmentRef.GetTable(SalesShipmentHeader);
        Clear(TargetAttachment);
        TargetAttachment.SaveAttachmentFromStream(LabelStream, ShipmentRef, SourceAttachment."File Name" + '.pdf');
    end;
}
