namespace Nubimancy.MysticalRoute.Tracking;

using Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Customer-facing tracking view showing shipment progress.
/// Only shows customer-visible events; no internal operations exposed.
/// </summary>
page 50004 "Shipment Tracking Portal"
{
    ApplicationArea = All;
    Caption = 'Shipment Tracking Portal';
    PageType = Card;
    AboutTitle = 'About Shipment Tracking';
    AboutText = 'Customer-facing tracking portal showing shipment progress with tracking events, current location, estimated arrival times, and visual status indicators for scroll deliveries.';
    SourceTable = "Transfer Header";
    UsageCategory = Tasks;
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(Content)
        {
            group(ShipmentInfo)
            {
                Caption = 'Shipment Information';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the transfer order number.';
                }
                field("Tracking Reference"; Rec."Tracking Reference")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the public tracking reference.';
                }
                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    ApplicationArea = All;
                    Caption = 'Origin';
                    ToolTip = 'Specifies the origin location.';
                }
                field("Transfer-to Code"; Rec."Transfer-to Code")
                {
                    ApplicationArea = All;
                    Caption = 'Destination';
                    ToolTip = 'Specifies the destination location.';
                }
            }
            group(TrackingStatus)
            {
                Caption = 'Current Status';

                field("Last Tracking Event"; Rec."Last Tracking Event")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the most recent tracking event.';
                    StyleExpr = EventStatusStyle;
                }
                field("Last Tracking DateTime"; Rec."Last Tracking DateTime")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the last tracking event occurred.';
                }
                field("Current Location Code"; Rec."Current Location Code")
                {
                    ApplicationArea = All;
                    Caption = 'Current Location';
                    ToolTip = 'Specifies the current location of the shipment.';
                }
                field("Est. Arrival DateTime"; Rec."Est. Arrival DateTime")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated arrival date and time.';
                }
            }
            part(TrackingTimeline; "Tracking Event Timeline")
            {
                ApplicationArea = All;
                Caption = 'Tracking Timeline';
                SubPageLink = "Transfer Order No." = field("No.");
                SubPageView = where("Customer Visible" = const(true));
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetEventStatusStyle();
    end;

    var
        EventStatusStyle: Text;

    local procedure SetEventStatusStyle()
    begin
        case Rec."Last Tracking Event" of
            "Tracking Event Type"::Departed:
                EventStatusStyle := 'Attention';
            "Tracking Event Type"::"Portal Transition":
                EventStatusStyle := 'Ambiguous';
            "Tracking Event Type"::"Customs Clearance":
                EventStatusStyle := 'Ambiguous';
            "Tracking Event Type"::"Route Change":
                EventStatusStyle := 'Attention';
            "Tracking Event Type"::Arrived:
                EventStatusStyle := 'Favorable';
            "Tracking Event Type"::"Delivery Confirmed":
                EventStatusStyle := 'Favorable';
            "Tracking Event Type"::Delayed:
                EventStatusStyle := 'Unfavorable';
            else
                EventStatusStyle := 'Standard';
        end;
    end;
}
