namespace Nubimancy.CoreFoundation.Trade;

page 80033 "Compliance Audit Log Page"
{
    ApplicationArea = All;
    Caption = 'Compliance Audit Log';
    Editable = false;
    PageType = List;
    AboutTitle = 'About Compliance Audit Log';
    AboutText = 'View compliance audit history for trade restrictions. Use filters to find validation results by date, document type, realm, item category, or restriction type. Track compliance validation outcomes.';
    SourceTable = "Compliance Audit Log";
    UsageCategory = History;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Validation Date"; Rec."Validation Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the check was performed.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document number.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item category.';
                }
                field("Restriction Type"; Rec."Restriction Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the restriction type.';
                }
                field("Validation Result"; Rec."Validation Result")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the validation result.';
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the user.';
                }
            }
        }
    }
}
