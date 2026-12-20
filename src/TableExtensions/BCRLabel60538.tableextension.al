tableextension 60538 "BCR Label 60538" extends "Sales Shipment Header"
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
            CalcFormula = exist("Document Attachment" where("Table ID" = const(110), "No." = field("No."), "Line No." = const(0), "File Name" = field("BCR Shopify Label Stem"), "File Extension" = const('pdf')));
        }
    }

}
