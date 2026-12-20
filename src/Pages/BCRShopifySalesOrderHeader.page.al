page 60550 "BCRShopifySalesOrderHeader"
{
    PageType = API;
    Caption = 'BCR Shopify Sales Order Header API';
    APIPublisher = 'BCR';
    APIGroup = 'apiShopify';
    APIVersion = 'v1.0';
    EntityName = 'shopifySalesOrderHeader';
    EntitySetName = 'shopifySalesOrderHeaders';
    SourceTable = "Sales Header";
    SourceTableView = where("Document Type" = const(Order));
    ODataKeyFields = SystemId;
    DelayedInsert = true;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId)
                {
                    Caption = 'Id';
                }
                field(number; Rec."No.")
                {
                    Caption = 'Number';
                }
                field(shopifyOrderNumber; Rec."Shpfy Order No.")
                {
                    Caption = 'Shopify Order Number';
                }
                field(shopifyOrderId; Rec."Shpfy Order Id")
                {
                    Caption = 'Shopify Order Id';
                }
                field(externalDocumentNumber; Rec."External Document No.")
                {
                    Caption = 'External Document Number';
                }
            }
        }
    }
}
