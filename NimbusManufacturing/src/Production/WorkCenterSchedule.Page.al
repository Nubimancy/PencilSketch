namespace Nubimancy.Manufacturing.Production;

page 83020 "Work Center Schedule"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Tasks;
    Caption = 'Work Center Schedule';
    AboutTitle = 'About Work Center Schedule';
    AboutText = 'View and manage work center scheduling and capacity. Monitor current and next week load, schedule maintenance, and calculate capacity utilization for production planning.';
    SourceTable = "Work Center";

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
                    ToolTip = 'Specifies the work center number.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the work center.';
                }
                field("Work Center Status"; Rec."Work Center Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current operational status of the work center.';
                }
            }
            group(Schedule)
            {
                Caption = 'Schedule Information';

                field(Capacity; Rec.Capacity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the capacity of the work center.';
                }
                field("Next Maintenance Date"; Rec."Next Maintenance Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next scheduled maintenance date for this work center.';
                }
                field(CurrentWeekLoad; CurrentWeekLoad)
                {
                    ApplicationArea = All;
                    Caption = 'Current Week Load (%)';
                    ToolTip = 'Specifies the load percentage for the current week.';
                    Editable = false;
                }
                field(NextWeekLoad; NextWeekLoad)
                {
                    ApplicationArea = All;
                    Caption = 'Next Week Load (%)';
                    ToolTip = 'Specifies the load percentage for the next week.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CalculateLoad)
            {
                ApplicationArea = All;
                Caption = 'Calculate Load';
                ToolTip = 'Calculates the current and next week load for this work center.';
                Image = Calculate;

                trigger OnAction()
                begin
                    CalculateWorkCenterLoad();
                end;
            }
            action(ScheduleMaintenance)
            {
                ApplicationArea = All;
                Caption = 'Schedule Maintenance';
                ToolTip = 'Checks and schedules maintenance for this work center.';
                Image = ServiceSetup;

                trigger OnAction()
                var
                    WorkCenterScheduler: Codeunit "Work Center Scheduler";
                begin
                    WorkCenterScheduler.ScheduleMaintenanceCheck(Rec."No.");
                    CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(CalculateLoad_Promoted; CalculateLoad)
                {
                }
                actionref(ScheduleMaintenance_Promoted; ScheduleMaintenance)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CalculateWorkCenterLoad();
    end;

    local procedure CalculateWorkCenterLoad()
    var
        WorkCenterScheduler: Codeunit "Work Center Scheduler";
        WeekStartDate: Date;
        WeekEndDate: Date;
    begin
        // Calculate current week load (Monday to Sunday)
        WeekStartDate := CalcDate('<-CW>', Today);
        WeekEndDate := CalcDate('<CW>', Today);
        CurrentWeekLoad := WorkCenterScheduler.GetWorkCenterLoad(Rec."No.", WeekStartDate, WeekEndDate);

        // Calculate next week load
        WeekStartDate := CalcDate('<1W>', WeekStartDate);
        WeekEndDate := CalcDate('<1W>', WeekEndDate);
        NextWeekLoad := WorkCenterScheduler.GetWorkCenterLoad(Rec."No.", WeekStartDate, WeekEndDate);
    end;

    var
        CurrentWeekLoad: Decimal;
        NextWeekLoad: Decimal;
}
