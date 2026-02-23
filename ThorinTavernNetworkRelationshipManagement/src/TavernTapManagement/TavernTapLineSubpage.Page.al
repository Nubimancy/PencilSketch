namespace Nubimancy.TavernNetwork.TavernTapManagement;

page 63055 TavernTapLineSubpage
{
    ApplicationArea = 'Nubimancy-Distribution';
    Caption = 'Tap Lines';
    PageType = ListPart;
    SourceTable = TavernTapLine;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(TapNo.; Rec.TapNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the tap number.';
                }
                field(AleTypeCode; Rec.AleTypeCode)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the ale assigned to this tap.';
                }
                field(ServingTemperature; Rec.ServingTemperature)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the optimal serving temperature (°C) for the ale on this tap.';
                }
                field(LastCleanedDate; Rec.LastCleanedDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies when this tap line was last cleaned.';
                    StyleExpr = CleaningStyle;
                }
                field(CleaningIntervalDays; Rec.CleaningIntervalDays)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the required cleaning interval in days.';
                }
                field(NextCleaningDueDate; Rec.NextCleaningDueDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the next date by which this tap must be cleaned.';
                    StyleExpr = CleaningStyle;
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies any tap-specific notes.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkCleaned)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Mark as Cleaned';
                Image = Refresh;
                ToolTip = 'Update the last cleaned date for the selected tap line to today.';

                trigger OnAction()
                begin
                    Rec.Validate(LastCleanedDate, Today());
                    Rec.Modify(true);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec.IsCleaningDue() then
            CleaningStyle := 'Attention'
        else
            CleaningStyle := 'Standard';
    end;

    var
        CleaningStyle: Text;
}
