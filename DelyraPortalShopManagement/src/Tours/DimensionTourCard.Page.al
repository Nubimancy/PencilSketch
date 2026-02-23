namespace Nubimancy.PortalShop.Tours;

page 61010 DimensionTourCard
{
    Caption = 'Dimension Tour Card';
    PageType = Card;
    ApplicationArea = All;
    SourceTable = DimensionTour;
    AboutTitle = 'Manage a pocket dimension tour';
    AboutText = 'Configure tour details, manage visitor bookings, and oversee dimensional access slot generation for this tour. Use the Visitor Registrations subpage to add visitors and trigger check-in workflows.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the unique tour number.';
                    ApplicationArea = All;
                }
                field(TourType; Rec.TourType)
                {
                    Caption = 'Tour Type';
                    ToolTip = 'Specifies the type of tour.';
                    ApplicationArea = All;
                }
                field("Status"; Rec."Status")
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the current status of the tour.';
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description for this tour.';
                    ApplicationArea = All;
                    MultiLine = true;
                }
            }
            group(Schedule)
            {
                Caption = 'Schedule';
                field(TourDate; Rec.TourDate)
                {
                    Caption = 'Tour Date';
                    ToolTip = 'Specifies the scheduled tour date.';
                    ApplicationArea = All;
                }
                field(TourTime; Rec.TourTime)
                {
                    Caption = 'Tour Time';
                    ToolTip = 'Specifies the scheduled tour start time.';
                    ApplicationArea = All;
                }
                field(DurationHours; Rec.DurationHours)
                {
                    Caption = 'Duration (Hours)';
                    ToolTip = 'Specifies the expected tour duration in hours.';
                    ApplicationArea = All;
                }
            }
            group(Capacity)
            {
                Caption = 'Capacity & Pricing';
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
                    Editable = false;
                }
                field(PricePerVisitor; Rec.PricePerVisitor)
                {
                    Caption = 'Price Per Visitor';
                    ToolTip = 'Specifies the tour price per visitor.';
                    ApplicationArea = All;
                }
            }
            group(Operations)
            {
                Caption = 'Operations';
                field(GuideStaffNo; Rec.GuideStaffNo)
                {
                    Caption = 'Guide Staff No.';
                    ToolTip = 'Specifies the staff member assigned as the tour guide.';
                    ApplicationArea = All;
                }
                field(DimensionZoneCode; Rec.DimensionZoneCode)
                {
                    Caption = 'Dimension Zone Code';
                    ToolTip = 'Specifies the dimensional zone or area that will be visited.';
                    ApplicationArea = All;
                }
            }
        }
        area(FactBoxes)
        {
            part(VisitorRegistrations; "Tour Visitor Subpage")
            {
                Caption = 'Visitor Registrations';
                ApplicationArea = All;
                SubPageLink = TourNo = field("No.");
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
                ToolTip = 'Confirms the tour and makes it ready for visitor check-in.';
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
                ToolTip = 'Marks this tour as completed.';
                ApplicationArea = All;
                Image = Completed;

                trigger OnAction()
                begin
                    Rec.Validate("Status", Rec.Status::Completed);
                    Rec.Modify(true);
                    CurrPage.Update(false);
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
            }
        }
    }
}
