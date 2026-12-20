pageextension 60529 "BCR Label 60529" extends "Sales Order List"
{
    layout
    {
        addafter("No.")
        {
            field("BCR Shopify Label Attached"; Rec."BCR Shopify Label Attached") { ApplicationArea = All; }
        }
    }
}
