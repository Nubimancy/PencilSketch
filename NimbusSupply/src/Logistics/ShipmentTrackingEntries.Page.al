namespace Nubimancy.Supply.Logistics;

page 81023 "Shipment Tracking Entries"
{
    Caption = 'Shipment Tracking Entries';
    PageType = ListPart;
    SourceTable = "Shipment Tracking Entry";
    ApplicationArea = All;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number for this tracking record.';
                }
                field("Tracking Date"; Rec."Tracking Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date and time when this tracking entry was recorded.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location where this tracking update was recorded.';
                }
                field("Shipment Status"; Rec."Shipment Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the shipment status at the time of this tracking entry.';
                }
                field("Status Update"; Rec."Status Update")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status update message for this tracking entry.';
                }
            }
        }
    }
}
