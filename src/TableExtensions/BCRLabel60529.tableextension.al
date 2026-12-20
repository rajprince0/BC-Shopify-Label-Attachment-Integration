tableextension 60529 "BCR Label 60529" extends "Sales Header"
{
    fields
    {
        field(60527; "BCR Shopify Label Stem"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(60528; "BCR Shopify Label Attached"; Boolean)
        {
            Caption = 'Label Attached';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = exist("Document Attachment" where(
                "Table ID" = const(36), "Document Type" = const(Order), "No." = field("No."), "Line No." = const(0), "File Name" = field("BCR Shopify Label Stem"), "File Extension" = const('pdf')));
        }
    }
    procedure SetBCRShopifyLabelStem()
    begin
        "BCR Shopify Label Stem" := DelChr("Shpfy Order No.", '<', '#');
    end;
}
