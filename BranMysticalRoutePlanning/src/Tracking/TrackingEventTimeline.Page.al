namespace Nubimancy.MysticalRoute.Tracking;

using Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Timeline subpage showing tracking events for a shipment.
/// Customer-facing: only shows customer-visible events.
/// </summary>
page 50008 "Tracking Event Timeline"
{
    ApplicationArea = All;
    Caption = 'Tracking Timeline';
    PageType = ListPart;
    SourceTable = "Tracking Event";
    SourceTableView = sorting("Transfer Order No.", "Event DateTime") order(descending);
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Event DateTime"; Rec."Event DateTime")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the event occurred.';
                }
                field("Event Type"; Rec."Event Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of tracking event.';
                    StyleExpr = EventTypeStyle;
                }
                field("Location Name"; Rec."Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location where the event occurred.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the event.';
                }
                field("New Est. Arrival"; Rec."New Est. Arrival")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the updated estimated arrival after this event.';
                    Visible = HasETAChange;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetEventTypeStyle();
        HasETAChange := Rec."New Est. Arrival" <> 0DT;
    end;

    var
        EventTypeStyle: Text;
        HasETAChange: Boolean;

    local procedure SetEventTypeStyle()
    begin
        case Rec."Event Type" of
            "Tracking Event Type"::Departed:
                EventTypeStyle := 'Attention';
            "Tracking Event Type"::"Portal Transition":
                EventTypeStyle := 'Ambiguous';
            "Tracking Event Type"::"Customs Clearance":
                EventTypeStyle := 'Ambiguous';
            "Tracking Event Type"::"Route Change":
                EventTypeStyle := 'Attention';
            "Tracking Event Type"::Arrived:
                EventTypeStyle := 'Favorable';
            "Tracking Event Type"::"Delivery Confirmed":
                EventTypeStyle := 'Favorable';
            "Tracking Event Type"::Delayed:
                EventTypeStyle := 'Unfavorable';
            else
                EventTypeStyle := 'Standard';
        end;
    end;
}
