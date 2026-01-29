namespace Nubimancy.SportsBroadcasting.Portal;

using Nubimancy.SportsBroadcasting.Enums;

page 55202 "Peak Portal Coordination"
{
    Caption = 'Peak Portal Coordination';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Portal Reservation";
    Editable = true;

    layout
    {
        area(Content)
        {
            repeater(Reservations)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number for this portal reservation.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event requiring portal transport.';
                }
                field("Attendee Name"; Rec."Attendee Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the attendee.';
                }
                field("Attendee Tier"; Rec."Attendee Tier")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attendee tier for portal access priority.';
                }
                field("Reservation Status"; Rec."Reservation Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of this portal reservation.';
                }
                field("Portal Mage Code"; Rec."Portal Mage Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the portal mage assigned to this reservation.';
                }
                field("Transport Date"; Rec."Transport Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of portal transport.';
                }
                field("Transport Time"; Rec."Transport Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scheduled time of portal transport.';
                }
                field("Origin City Code"; Rec."Origin City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city of origin.';
                }
                field("Destination City Code"; Rec."Destination City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the destination city.';
                }
                field("Estimated Cost"; Rec."Estimated Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated cost of this portal transport.';
                }
                field("Waitlist Position"; Rec."Waitlist Position")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the waitlist position if not yet confirmed.';
                }
                field("Is Backup"; Rec."Is Backup")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this is a backup portal reservation.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OptimizeCapacity)
            {
                Caption = 'Optimize Capacity';
                ToolTip = 'Runs the portal capacity optimizer to allocate slots by attendee tier priority.';
                ApplicationArea = All;
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Optimizer: Codeunit "Portal Capacity Optimizer";
                begin
                    Rec.TestField("Event No.");
                    Optimizer.OptimizeCapacity(Rec."Event No.");
                    CurrPage.Update(false);
                    Message('Portal capacity optimization complete.');
                end;
            }
            action(ReallocateWaitlist)
            {
                Caption = 'Reallocate from Waitlist';
                ToolTip = 'Reallocates available capacity to waitlisted attendees.';
                ApplicationArea = All;
                Image = Recalculate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    Optimizer: Codeunit "Portal Capacity Optimizer";
                begin
                    Rec.TestField("Event No.");
                    Optimizer.ReallocateFromWaitlist(Rec."Event No.");
                    CurrPage.Update(false);
                    Message('Waitlist reallocation complete.');
                end;
            }
            action(ViewSummary)
            {
                Caption = 'View Allocation Summary';
                ToolTip = 'Displays a summary of portal capacity allocation by attendee tier.';
                ApplicationArea = All;
                Image = Statistics;
                Promoted = true;
                PromotedCategory = Report;

                trigger OnAction()
                var
                    Optimizer: Codeunit "Portal Capacity Optimizer";
                    Fighters: Integer;
                    Judges: Integer;
                    VIPs: Integer;
                    Spectators: Integer;
                    Waitlisted: Integer;
                    TotalCapacity: Integer;
                begin
                    Rec.TestField("Event No.");
                    Optimizer.GetAllocationSummary(Rec."Event No.", Fighters, Judges, VIPs, Spectators, Waitlisted);
                    TotalCapacity := Optimizer.GetTotalPortalCapacity(Rec."Event No.");
                    Message(
                        'Portal Allocation Summary\' +
                        '========================\' +
                        'Total Capacity: %1\' +
                        'Fighters: %2\' +
                        'Judges: %3\' +
                        'VIPs: %4\' +
                        'Spectators: %5\' +
                        'Waitlisted: %6',
                        TotalCapacity, Fighters, Judges, VIPs, Spectators, Waitlisted);
                end;
            }
        }
    }
}
