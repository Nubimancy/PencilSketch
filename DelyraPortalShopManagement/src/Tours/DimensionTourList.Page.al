namespace Nubimancy.PortalShop.Tours;

page 61009 DimensionTourList
{
    Caption = 'Dimension Tour List';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = DimensionTour;
    CardPageId = "Dimension Tour Card";
    AboutTitle = 'Manage pocket dimension tours';
    AboutText = 'Schedule and manage visitor tours of Delyra''s pocket dimension workshop. Track tour types (public, VIP, scholar, press), visitor capacity, guide assignments, access slot generation, and pricing.';

    layout
    {
        area(Content)
        {
            repeater(Tours)
            {
                field("No."; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the tour number.';
                    ApplicationArea = All;
                }
                field(TourDate; Rec.TourDate)
                {
                    Caption = 'Tour Date';
                    ToolTip = 'Specifies the date of the tour.';
                    ApplicationArea = All;
                }
                field(TourTime; Rec.TourTime)
                {
                    Caption = 'Tour Time';
                    ToolTip = 'Specifies the start time of the tour.';
                    ApplicationArea = All;
                }
                field(TourType; Rec.TourType)
                {
                    Caption = 'Tour Type';
                    ToolTip = 'Specifies the type of tour.';
                    ApplicationArea = All;
                }
                field(Capacity; Rec.Capacity)
                {
                    Caption = 'Capacity';
                    ToolTip = 'Specifies the maximum number of visitors.';
                    ApplicationArea = All;
                }
                field(ConfirmedVisitors; Rec.ConfirmedVisitors)
                {
                    Caption = 'Confirmed Visitors';
                    ToolTip = 'Specifies the number of confirmed visitors.';
                    ApplicationArea = All;
                }
                field(GuideStaffNo; Rec.GuideStaffNo)
                {
                    Caption = 'Guide Staff No.';
                    ToolTip = 'Specifies the assigned tour guide.';
                    ApplicationArea = All;
                }
                field("Status"; Rec."Status")
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the tour status.';
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field(PricePerVisitor; Rec.PricePerVisitor)
                {
                    Caption = 'Price Per Visitor';
                    ToolTip = 'Specifies the price charged per visitor.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ConfirmTour)
            {
                Caption = 'Confirm Tour';
                ToolTip = 'Confirms the selected tour and makes it available for visitor check-in.';
                ApplicationArea = All;
                Image = Approve;

                trigger OnAction()
                begin
                    Rec.Validate("Status", Rec.Status::Confirmed);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(CompleteTour)
            {
                Caption = 'Complete Tour';
                ToolTip = 'Marks the selected tour as completed.';
                ApplicationArea = All;
                Image = Completed;

                trigger OnAction()
                begin
                    Rec.Validate("Status", Rec.Status::Completed);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(CancelTour)
            {
                Caption = 'Cancel Tour';
                ToolTip = 'Cancels the selected tour. Existing access slots will need to be revoked separately.';
                ApplicationArea = All;
                Image = Cancel;

                trigger OnAction()
                begin
                    if Confirm(ConfirmCancelLbl, false, Rec."No.") then begin
                        Rec.Validate("Status", Rec.Status::Cancelled);
                        Rec.Modify(true);
                        CurrPage.Update(false);
                    end;
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(ConfirmTour_Promoted; ConfirmTour)
                {
                }
                actionref(CompleteTour_Promoted; CompleteTour)
                {
                }
                actionref(CancelTour_Promoted; CancelTour)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Open:
                StatusStyle := 'Ambiguous';
            Rec.Status::Confirmed:
                StatusStyle := 'Favorable';
            Rec.Status::InProgress:
                StatusStyle := 'Favorable';
            Rec.Status::Completed:
                StatusStyle := 'Standard';
            Rec.Status::Cancelled:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Standard';
        end;
    end;

    var
        StatusStyle: Text;
        ConfirmCancelLbl: Label 'Are you sure you want to cancel tour %1?', Comment = '%1 = Tour No.';
}
