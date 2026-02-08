namespace Nubimancy.Tournament.Setup;

page 53099 "Tournament Setup"
{
    ApplicationArea = All;
    Caption = 'Tournament Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    AboutTitle = 'About Tournament Setup';
    AboutText = 'Configure tournament qualification thresholds, bracket capacity, match point values, and arena difficulty weightings. These settings determine how fighters qualify for Peak Tournaments and how points are calculated based on match results and arena difficulty.';
    SourceTable = "Tournament Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(QualificationSettings)
            {
                Caption = 'Qualification Settings';

                field("Peak Qualification Threshold"; Rec."Peak Qualification Threshold")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum qualification points required for automatic Peak Tournament qualification.';
                }
                field("Peak Bracket Capacity"; Rec."Peak Bracket Capacity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of fighters in the Peak Tournament bracket.';
                }
            }
            group(MatchPoints)
            {
                Caption = 'Match Point Values';

                field("Win Base Points"; Rec."Win Base Points")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the base qualification points awarded for a match win before arena weighting.';
                }
                field("Loss Base Points"; Rec."Loss Base Points")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the base qualification points awarded for a match loss before arena weighting.';
                }
                field("Draw Base Points"; Rec."Draw Base Points")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the base qualification points awarded for a match draw before arena weighting.';
                }
            }
            group(ArenaWeightings)
            {
                Caption = 'Arena Difficulty Weightings';

                field("Volcanic Arena Weighting"; Rec."Volcanic Arena Weighting")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difficulty weighting multiplier for Volcanic arena matches.';
                }
                field("Sea Arena Weighting"; Rec."Sea Arena Weighting")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difficulty weighting multiplier for Sea arena matches.';
                }
                field("Desert Arena Weighting"; Rec."Desert Arena Weighting")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difficulty weighting multiplier for Desert arena matches.';
                }
                field("Underground Arena Weighting"; Rec."Underground Arena Weighting")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difficulty weighting multiplier for Underground arena matches.';
                }
                field("Mountain Arena Weighting"; Rec."Mountain Arena Weighting")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difficulty weighting multiplier for Mountain arena matches.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
