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
                }
                field("Tracking Date"; Rec."Tracking Date")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("Shipment Status"; Rec."Shipment Status")
                {
                    ApplicationArea = All;
                }
                field("Status Update"; Rec."Status Update")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
