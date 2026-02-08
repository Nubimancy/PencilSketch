namespace Nubimancy.MultiPlanar.Foundation;

page 59000 "Dimensional Work Center Mgmt."
{
    Caption = 'Dimensional Work Center Management';
    PageType = List;
    SourceTable = "Dimensional Work Center";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Dimensional Work Center Card";
    AboutTitle = 'Oversee dimensional work centers';
    AboutText = 'View and manage all dimensional work centers, monitor time acceleration ratios, track operational status, and schedule temporal anchor safety checks for pocket dimension production facilities.';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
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
                field("Time Acceleration Ratio"; Rec."Time Acceleration Ratio")
                {
                    Caption = 'Time Acceleration Ratio';
                    ToolTip = 'Specifies the time acceleration ratio.';
                    ApplicationArea = All;
                }
                field("Dimensional Status"; Rec."Dimensional Status")
                {
                    Caption = 'Dimensional Status';
                    ToolTip = 'Specifies the current operational status.';
                    ApplicationArea = All;
                }
                field("Last Safety Check Date"; Rec."Last Safety Check Date")
                {
                    Caption = 'Last Safety Check Date';
                    ToolTip = 'Specifies the last safety check date.';
                    ApplicationArea = All;
                }
                field("Next Safety Check Date"; Rec."Next Safety Check Date")
                {
                    Caption = 'Next Safety Check Date';
                    ToolTip = 'Specifies the next required safety check date.';
                    ApplicationArea = All;
                }
                field("Work Center No."; Rec."Work Center No.")
                {
                    Caption = 'Work Center No.';
                    ToolTip = 'Specifies the linked BC work center.';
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
                ToolTip = 'Run a temporal anchor safety check on the selected work center.';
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
        area(Navigation)
        {
            action(AnchorHistory)
            {
                Caption = 'Anchor Check History';
                ToolTip = 'View the temporal anchor check history for this work center.';
                ApplicationArea = All;
                Image = History;
                RunObject = page "Temporal Anchor Monitor";
                RunPageLink = "Dimensional Work Center" = field(Code);
            }
        }
    }
}
