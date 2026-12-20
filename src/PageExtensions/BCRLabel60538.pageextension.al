pageextension 60538 "BCR Label 60538" extends "Posted Sales Shipments"
{
    layout
    {
        addafter("No.")
        {
            field("BCR Shopify Label Attached"; Rec."BCR Shopify Label Attached") { ApplicationArea = All; }
        }
    }
}
