namespace Nubimancy.Supply.Logistics;

page 81021 "Shipment Card"
{
    Caption = 'Shipment Card';
    PageType = Card;
    AboutTitle = 'About Shipment';
    AboutText = 'View and edit detailed information for a shipment. Manage shipping details, track delivery dates, monitor costs, and view shipment lines and tracking entries. Navigate related records using the navigation pane.';
    SourceTable = "Shipment Header";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Shipment Status"; Rec."Shipment Status")
                {
                    ApplicationArea = All;
                }
                field("Route Code"; Rec."Route Code")
                {
                    ApplicationArea = All;
                }
            }
            group("Shipping Details")
            {
                Caption = 'Shipping Details';

                field("Origin Location Code"; Rec."Origin Location Code")
                {
                    ApplicationArea = All;
                }
                field("Destination Location Code"; Rec."Destination Location Code")
                {
                    ApplicationArea = All;
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                }
                field("Planned Shipment Date"; Rec."Planned Shipment Date")
                {
                    ApplicationArea = All;
                }
                field("Actual Shipment Date"; Rec."Actual Shipment Date")
                {
                    ApplicationArea = All;
                }
                field("Expected Delivery Date"; Rec."Expected Delivery Date")
                {
                    ApplicationArea = All;
                }
                field("Actual Delivery Date"; Rec."Actual Delivery Date")
                {
                    ApplicationArea = All;
                }
                field("Total Weight"; Rec."Total Weight")
                {
                    ApplicationArea = All;
                }
                field("Total Cost"; Rec."Total Cost")
                {
                    ApplicationArea = All;
                }
            }
            part(Lines; "Shipment Line List")
            {
                ApplicationArea = All;
                SubPageLink = "Shipment No." = field("No.");
            }
            part(Tracking; "Shipment Tracking Entries")
            {
                ApplicationArea = All;
                SubPageLink = "Shipment No." = field("No.");
            }
        }
    }
}
