namespace Nubimancy.SportsBroadcasting.Narrative;

page 55035 "Hall of Fame Entry Card"
{
    Caption = 'Hall of Fame Entry';
    PageType = Card;
    SourceTable = "Hall of Fame Entry";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for this Hall of Fame entry.';
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of Hall of Fame entry.';
                }
                field("Inductee Name"; Rec."Inductee Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the inductee.';
                }
                field("Fighter Code"; Rec."Fighter Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fighter code (for fighter inductees).';
                }
                field("Induction Date"; Rec."Induction Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this entry was inducted.';
                }
                field("Induction Season"; Rec."Induction Season")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the season of induction.';
                }
            }
            group(Achievements)
            {
                Caption = 'Achievements';

                field("Achievement Summary"; Rec."Achievement Summary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a summary of achievements.';
                }
                field(CareerHighlightsField; CareerHighlightsText)
                {
                    ApplicationArea = All;
                    Caption = 'Career Highlights';
                    ToolTip = 'Specifies detailed career highlights.';
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        Rec.SetCareerHighlights(CareerHighlightsText);
                    end;
                }
            }
            group(Statistics)
            {
                Caption = 'Career Statistics';

                field("Total Seasons"; Rec."Total Seasons")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total number of seasons competed.';
                }
                field("Total Matches"; Rec."Total Matches")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total number of matches.';
                }
                field("Win Record"; Rec."Win Record")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total wins.';
                }
                field("Championship Wins"; Rec."Championship Wins")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of championships won.';
                }
                field("Peak Qualifications"; Rec."Peak Qualifications")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of Peak championship qualifications.';
                }
            }
            group(LegacyInfo)
            {
                Caption = 'Legacy & Historical Significance';

                field("Legendary Match No."; Rec."Legendary Match No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the most legendary match.';
                }
                field("Historical Significance"; Rec."Historical Significance")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the historical significance of this entry.';
                }
                field("Display Order"; Rec."Display Order")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the display order in Hall of Fame.';
                }
                field("Featured Entry"; Rec."Featured Entry")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this is a featured entry.';
                }
            }
        }
    }

    var
        CareerHighlightsText: Text;

    trigger OnAfterGetRecord()
    begin
        CareerHighlightsText := Rec.GetCareerHighlights();
    end;
}
