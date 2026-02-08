namespace Nubimancy.MysticalRoute.Portal;

using Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Manage portal bookings and reservation status.
/// </summary>
page 50003 "Portal Reservation List"
{
    ApplicationArea = All;
    Caption = 'Portal Reservations';
    PageType = List;
    AboutTitle = 'About Portal Reservations';
    AboutText = 'Manage portal bookings with reservation dates, time slots, transfer orders, shipment weights, estimated costs, confirmation numbers, and reservation status tracking.';
    SourceTable = "Portal Reservation";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number.';
                }
                field("Portal Service Code"; Rec."Portal Service Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the portal service.';
                }
                field("Portal Service Description"; Rec."Portal Service Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the portal service description.';
                }
                field("Reservation Date"; Rec."Reservation Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reservation date.';
                }
                field("Reservation Time"; Rec."Reservation Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reservation time slot.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reservation status.';
                    StyleExpr = StatusStyle;
                }
                field("Transfer Order No."; Rec."Transfer Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the associated transfer order.';
                }
                field("Shipment Weight (kg)"; Rec."Shipment Weight (kg)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the shipment weight.';
                }
                field("Estimated Cost"; Rec."Estimated Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated cost.';
                }
                field("Confirmation No."; Rec."Confirmation No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the confirmation number.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ConfirmReservation)
            {
                ApplicationArea = All;
                Caption = 'Confirm';
                ToolTip = 'Confirms the selected reservation.';
                Image = Approve;

                trigger OnAction()
                var
                    PortalIntegration: Codeunit "Portal Service Integration";
                begin
                    PortalIntegration.ConfirmReservation(Rec."Entry No.");
                    CurrPage.Update(false);
                end;
            }
            action(CancelReservation)
            {
                ApplicationArea = All;
                Caption = 'Cancel';
                ToolTip = 'Cancels the selected reservation.';
                Image = Cancel;

                trigger OnAction()
                var
                    PortalIntegration: Codeunit "Portal Service Integration";
                    CancelReason: Text[250];
                begin
                    CancelReason := '';
                    if Page.RunModal(Page::"Cancel Reason Dialog", Rec) = Action::OK then begin
                        PortalIntegration.CancelReservation(Rec."Entry No.", CancelReason);
                        CurrPage.Update(false);
                    end;
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
                actionref(ConfirmReservation_Promoted; ConfirmReservation)
                {
                }
                actionref(CancelReservation_Promoted; CancelReservation)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStatusStyle();
    end;

    var
        StatusStyle: Text;

    local procedure SetStatusStyle()
    begin
        case Rec.Status of
            "Reservation Status"::Pending:
                StatusStyle := 'Ambiguous';
            "Reservation Status"::Confirmed:
                StatusStyle := 'Favorable';
            "Reservation Status"::"In Transit":
                StatusStyle := 'Attention';
            "Reservation Status"::Completed:
                StatusStyle := 'Favorable';
            "Reservation Status"::Cancelled:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Standard';
        end;
    end;
}
