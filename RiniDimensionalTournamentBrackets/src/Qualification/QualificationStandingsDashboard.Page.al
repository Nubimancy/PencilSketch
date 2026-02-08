namespace Nubimancy.Tournament.Qualification;

using Nubimancy.Tournament.Arena;

page 53030 "Qualification Standings"
{
    Caption = 'Qualification Standings Dashboard';
    PageType = List;
    AboutTitle = 'View Fighter Qualification Standings';
    AboutText = 'Monitor fighter qualification points, weighted scores by arena difficulty, and championship qualification status across seasonal competitions.';
    SourceTable = "Qualification Point Ledger";
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Fighter Contact No."; Rec."Fighter Contact No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fighter contact number.';
                }
                field("Fighter Name"; Rec."Fighter Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fighter name.';
                }
                field("Season Code"; Rec."Season Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the season.';
                }
                field("Arena Type"; Rec."Arena Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena type.';
                }
                field("Base Points"; Rec."Base Points")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies base points before weighting.';
                }
                field("Arena Weighting"; Rec."Arena Weighting")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena difficulty weighting.';
                }
                field("Weighted Points"; Rec."Weighted Points")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies points after arena weighting.';
                }
                field("Entry Date"; Rec."Entry Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date points were earned.';
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of entry.';
                }
                field("Qualification Status"; Rec."Qualification Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the qualification status.';
                }
            }
        }
        area(FactBoxes)
        {
            part(QualificationSummary; "Qualification Summary FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Fighter Contact No." = field("Fighter Contact No."), "Season Code" = field("Season Code");
            }
        }
    }
}
