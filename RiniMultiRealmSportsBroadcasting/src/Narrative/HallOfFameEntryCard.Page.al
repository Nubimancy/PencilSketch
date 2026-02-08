namespace Nubimancy.SportsBroadcasting.Narrative;

page 55035 "Hall of Fame Entry Card"
{
    Caption = 'Hall of Fame Entry';
    PageType = Card;
    AboutTitle = 'Document Fighter Legacy and Achievements';
    AboutText = 'Record Hall of Fame inductee profiles with career statistics, championship wins, legendary matches, historical significance, and achievement highlights for fan engagement.';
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
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                }
                field("Inductee Name"; Rec."Inductee Name")
                {
                    ApplicationArea = All;
                }
                field("Fighter Code"; Rec."Fighter Code")
                {
                    ApplicationArea = All;
                }
                field("Induction Date"; Rec."Induction Date")
                {
                    ApplicationArea = All;
                }
                field("Induction Season"; Rec."Induction Season")
                {
                    ApplicationArea = All;
                }
            }
            group(Achievements)
            {
                Caption = 'Achievements';

                field("Achievement Summary"; Rec."Achievement Summary")
                {
                    ApplicationArea = All;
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
                }
                field("Total Matches"; Rec."Total Matches")
                {
                    ApplicationArea = All;
                }
                field("Win Record"; Rec."Win Record")
                {
                    ApplicationArea = All;
                }
                field("Championship Wins"; Rec."Championship Wins")
                {
                    ApplicationArea = All;
                }
                field("Peak Qualifications"; Rec."Peak Qualifications")
                {
                    ApplicationArea = All;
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
                }
                field("Display Order"; Rec."Display Order")
                {
                    ApplicationArea = All;
                }
                field("Featured Entry"; Rec."Featured Entry")
                {
                    ApplicationArea = All;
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
