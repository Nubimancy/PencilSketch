namespace Nubimancy.SportsBroadcasting.Portal;

page 55020 "Peak Portal Coordination"
{
    Caption = 'Peak Portal Coordination';
    PageType = Document;
    AboutTitle = 'Coordinate Portal Transportation Services';
    AboutText = 'Manage portal mage reservations, optimize capacity allocation, track costs, and coordinate backup services for spectator and attendee transportation to arena events.';
    SourceTable = "Portal Reservation";
    ApplicationArea = All;
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Reservation No."; Rec."Reservation No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for this portal reservation.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event this reservation is for.';
                }
                field("Tournament Code"; Rec."Tournament Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the tournament code.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status of this reservation.';
                }
            }
            group(PortalService)
            {
                Caption = 'Portal Service';

                field("Portal Service Code"; Rec."Portal Service Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the portal mage service.';
                }
                field("Backup Service Code"; Rec."Backup Service Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the backup portal mage service.';
                }
                field("Backup Activated"; Rec."Backup Activated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the backup portal service was activated.';
                }
            }
            group(Schedule)
            {
                Caption = 'Schedule';

                field("Reservation Date"; Rec."Reservation Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date for this portal reservation.';
                }
                field("Departure Time"; Rec."Departure Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the departure time.';
                }
                field("Return Time"; Rec."Return Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the return time.';
                }
            }
            group(Capacity)
            {
                Caption = 'Capacity';

                field("Attendee Type"; Rec."Attendee Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of attendees for this reservation.';
                }
                field("Reserved Capacity"; Rec."Reserved Capacity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of spots reserved.';
                }
                field("Confirmed Attendees"; Rec."Confirmed Attendees")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of confirmed attendees.';
                }
            }
            group(Costing)
            {
                Caption = 'Costing';

                field("Total Cost"; Rec."Total Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total cost for this reservation.';
                }
                field("Cost Allocated"; Rec."Cost Allocated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the cost has been allocated.';
                }
            }
            group(CapacityVisualization)
            {
                Caption = 'Capacity Visualization';

                field(TotalCapacityField; TotalCapacity)
                {
                    ApplicationArea = All;
                    Caption = 'Total Available Capacity';
                    ToolTip = 'Specifies the total portal capacity available.';
                    Editable = false;
                }
                field(AllocationSummaryField; AllocationSummary)
                {
                    ApplicationArea = All;
                    Caption = 'Allocation Summary';
                    ToolTip = 'Specifies the capacity allocation summary.';
                    Editable = false;
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OptimizeCapacity)
            {
                ApplicationArea = All;
                Caption = 'Optimize Portal Capacity';
                ToolTip = 'Run capacity optimization for this event.';
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Optimizer: Codeunit "Portal Capacity Optimizer";
                    EventNoRequiredErr: Label 'Please specify an Event No. first.';
                    OptimizationSuccessMsg: Label 'Capacity optimization completed successfully.\%1', Comment = '%1 = Allocation Summary';
                    OptimizationFailedErr: Label 'Capacity optimization failed:\%1', Comment = '%1 = Allocation Summary';
                    ErrorInfo: ErrorInfo;
                begin
                    if Rec."Event No." = '' then begin
                        ErrorInfo.Title := 'Event Number Required';
                        ErrorInfo.Message := EventNoRequiredErr;
                        ErrorInfo.AddAction('Edit Reservation', Codeunit::"Portal Capacity Optimizer", 'EditReservation');
                        Error(ErrorInfo);
                    end;

                    if Optimizer.OptimizeCapacity(Rec."Event No.", TotalCapacity, AllocationSummary) then
                        Message(OptimizationSuccessMsg, AllocationSummary)
                    else begin
                        ErrorInfo.Title := 'Optimization Failed';
                        ErrorInfo.Message := StrSubstNo(OptimizationFailedErr, AllocationSummary);
                        ErrorInfo.AddAction('View Event Details', Codeunit::"Portal Capacity Optimizer", 'ViewEventDetails');
                        Error(ErrorInfo);
                    end;

                    CurrPage.Update(false);
                end;
            }
            action(CalculateCost)
            {
                ApplicationArea = All;
                Caption = 'Calculate Cost';
                ToolTip = 'Calculate the total cost for this reservation.';
                Image = CalculateInvoiceDiscount;

                trigger OnAction()
                var
                    Optimizer: Codeunit "Portal Capacity Optimizer";
                    CostCalculatedMsg: Label 'Cost calculated: %1', Comment = '%1 = Total Cost';
                begin
                    Optimizer.CalculateReservationCost(Rec);
                    CurrPage.Update(false);
                    Message(CostCalculatedMsg, Rec."Total Cost");
                end;
            }
            action(ConfirmReservation)
            {
                ApplicationArea = All;
                Caption = 'Confirm Reservation';
                ToolTip = 'Confirm this portal reservation.';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ReservationConfirmedMsg: Label 'Reservation confirmed.';
                begin
                    if Rec.Status = Rec.Status::Pending then begin
                        Rec.Status := Rec.Status::Confirmed;
                        Rec.Modify();
                        CurrPage.Update(false);
                        Message(ReservationConfirmedMsg);
                    end;
                end;
            }
            action(ActivateBackup)
            {
                ApplicationArea = All;
                Caption = 'Activate Backup Portal';
                ToolTip = 'Activate the backup portal service.';
                Image = SwitchCompanies;

                trigger OnAction()
                var
                    NoBackupServiceErr: Label 'No backup service specified.';
                    ConfirmActivateBackupQst: Label 'Activate backup portal service %1?', Comment = '%1 = Backup Service Code';
                    BackupActivatedMsg: Label 'Backup portal service activated.';
                    ErrorInfo: ErrorInfo;
                begin
                    if Rec."Backup Service Code" = '' then begin
                        ErrorInfo.Title := 'Backup Service Not Specified';
                        ErrorInfo.Message := NoBackupServiceErr;
                        ErrorInfo.AddAction('Edit Reservation', Codeunit::"Portal Capacity Optimizer", 'EditReservation');
                        Error(ErrorInfo);
                    end;

                    if Confirm(ConfirmActivateBackupQst, false, Rec."Backup Service Code") then begin
                        Rec."Backup Activated" := true;
                        Rec.Modify();
                        CurrPage.Update(false);
                        Message(BackupActivatedMsg);
                    end;
                end;
            }
        }
        area(Navigation)
        {
            action(PortalServices)
            {
                ApplicationArea = All;
                Caption = 'Portal Mage Services';
                ToolTip = 'View available portal mage services.';
                Image = ServiceLines;
                RunObject = page "Portal Mage Services";
            }
        }
    }

    var
        TotalCapacity: Integer;
        AllocationSummary: Text;
}
