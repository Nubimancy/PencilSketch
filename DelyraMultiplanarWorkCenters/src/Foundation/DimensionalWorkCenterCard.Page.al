namespace Nubimancy.MultiPlanar.Foundation;

page 59001 "Dimensional Work Center Card"
{
    Caption = 'Dimensional Work Center Card';
    PageType = Card;
    SourceTable = "Dimensional Work Center";
    ApplicationArea = All;
    AboutTitle = 'Manage dimensional work centers';
    AboutText = 'Configure and monitor dimensional work centers with time acceleration capabilities. Manage temporal anchor stability, safety check schedules, and staff hour limits for production in pocket dimensions.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Code"; Rec.Code)
                {
                    Caption = 'Code';
                    ApplicationArea = All;
                }
                field("Name"; Rec.Name)
                {
                    Caption = 'Name';
                    ApplicationArea = All;
                }
                field("Description"; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description.';
                    ApplicationArea = All;
                }
                field("Work Center No."; Rec."Work Center No.")
                {
                    Caption = 'Work Center No.';
                    ToolTip = 'Specifies the linked BC work center.';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the physical location.';
                    ApplicationArea = All;
                }
            }
            group(DimensionalConfiguration)
            {
                Caption = 'Dimensional Configuration';

                field("Time Acceleration Ratio"; Rec."Time Acceleration Ratio")
                {
                    Caption = 'Time Acceleration Ratio';
                    ToolTip = 'Specifies the time acceleration ratio (e.g., 5.0 = 5 dimension days per 1 real day).';
                    ApplicationArea = All;
                }
                field("Dimensional Status"; Rec."Dimensional Status")
                {
                    Caption = 'Dimensional Status';
                    ToolTip = 'Specifies the current operational status.';
                    ApplicationArea = All;
                }
                field("Max Staff Hours Per Day"; Rec."Max Staff Hours Per Day")
                {
                    Caption = 'Max Staff Hours Per Day';
                    ToolTip = 'Specifies the maximum real-world hours staff may work per day.';
                    ApplicationArea = All;
                }
            }
            group(SafetyMonitoring)
            {
                Caption = 'Safety Monitoring';

                field("Last Safety Check Date"; Rec."Last Safety Check Date")
                {
                    Caption = 'Last Safety Check Date';
                    ToolTip = 'Specifies the last safety check date.';
                    ApplicationArea = All;
                }
                field("Safety Check Interval (Days)"; Rec."Safety Check Interval (Days)")
                {
                    Caption = 'Safety Check Interval (Days)';
                    ToolTip = 'Specifies days between required safety checks.';
                    ApplicationArea = All;
                }
                field("Next Safety Check Date"; Rec."Next Safety Check Date")
                {
                    Caption = 'Next Safety Check Date';
                    ToolTip = 'Specifies the next required safety check.';
                    ApplicationArea = All;
                }
                field("Active Production Orders"; Rec."Active Production Orders")
                {
                    Caption = 'Active Production Orders';
                    ToolTip = 'Specifies active production orders.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(RunSafetyCheck)
            {
                Caption = 'Run Safety Check';
                ToolTip = 'Run a temporal anchor safety check.';
                ApplicationArea = All;
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SafetyMonitor: Codeunit "Temporal Anchor Safety Mon.";
                begin
                    SafetyMonitor.RunSafetyCheck(Rec.Code);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
