namespace Nubimancy.PortalShop.Tours;

page 61011 TourVisitorSubpage
{
    Caption = 'Visitor Registrations';
    PageType = ListPart;
    ApplicationArea = All;
    SourceTable = TourVisitor;

    layout
    {
        area(Content)
        {
            repeater(Visitors)
            {
                field(EntryNo; Rec.EntryNo)
                {
                    Caption = 'Entry No.';
                    ToolTip = 'Specifies the entry number for this visitor record.';
                    ApplicationArea = All;
                }
                field(VisitorName; Rec.VisitorName)
                {
                    Caption = 'Visitor Name';
                    ToolTip = 'Specifies the name of the visitor.';
                    ApplicationArea = All;
                }
                field(CustomerNo; Rec.CustomerNo)
                {
                    Caption = 'Customer No.';
                    ToolTip = 'Specifies the customer number if registered.';
                    ApplicationArea = All;
                }
                field(VIPTier; Rec.VIPTier)
                {
                    Caption = 'VIP Tier';
                    ToolTip = 'Specifies the VIP tier of this visitor.';
                    ApplicationArea = All;
                }
                field(CheckInStatus; Rec.CheckInStatus)
                {
                    Caption = 'Check-In Status';
                    ToolTip = 'Specifies the check-in status of this visitor.';
                    ApplicationArea = All;
                    StyleExpr = CheckInStyle;
                }
                field(AccessSlotNo; Rec.AccessSlotNo)
                {
                    Caption = 'Access Slot No.';
                    ToolTip = 'Specifies the dimensional access slot assigned to this visitor.';
                    ApplicationArea = All;
                }
                field(RegistrationDate; Rec.RegistrationDate)
                {
                    Caption = 'Registration Date';
                    ToolTip = 'Specifies when the visitor was registered.';
                    ApplicationArea = All;
                }
                field(SpecialRequirements; Rec.SpecialRequirements)
                {
                    Caption = 'Special Requirements';
                    ToolTip = 'Specifies any special requirements for this visitor.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CheckIn)
            {
                Caption = 'Check In';
                ToolTip = 'Checks in the selected visitor for the tour.';
                ApplicationArea = All;
                Image = Approve;

                trigger OnAction()
                var
                    TourBooking: Codeunit TourBookingWorkflow;
                begin
                    TourBooking.CheckInVisitor(Rec.EntryNo);
                    CurrPage.Update(false);
                end;
            }
            action(CancelVisitor)
            {
                Caption = 'Cancel Visitor';
                ToolTip = 'Cancels the selected visitor booking and revokes their access slot.';
                ApplicationArea = All;
                Image = Cancel;

                trigger OnAction()
                var
                    TourBooking: Codeunit TourBookingWorkflow;
                begin
                    if Confirm(ConfirmCancelVisitorLbl, false, Rec.VisitorName) then begin
                        TourBooking.CancelBooking(Rec.EntryNo, CancelledByStaffLbl);
                        CurrPage.Update(false);
                    end;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        case Rec.CheckInStatus of
            Rec.CheckInStatus::Registered:
                CheckInStyle := 'Ambiguous';
            Rec.CheckInStatus::CheckedIn:
                CheckInStyle := 'Favorable';
            Rec.CheckInStatus::NoShow:
                CheckInStyle := 'Unfavorable';
            Rec.CheckInStatus::Cancelled:
                CheckInStyle := 'Unfavorable';
            else
                CheckInStyle := 'Standard';
        end;
    end;

    var
        CheckInStyle: Text;
        ConfirmCancelVisitorLbl: Label 'Are you sure you want to cancel the booking for visitor %1?', Comment = '%1 = Visitor Name';
        CancelledByStaffLbl: Label 'Cancelled by staff';
}
