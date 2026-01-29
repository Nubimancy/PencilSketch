namespace Nubimancy.SportsBroadcasting.Narrative;

page 55205 "Hall of Fame"
{
    Caption = 'Hall of Fame';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Hall of Fame Entry";
    Editable = true;

    layout
    {
        area(Content)
        {
            repeater(Entries)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number.';
                }
                field("Fighter Name"; Rec."Fighter Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the Hall of Fame inductee.';
                }
                field("Legacy Title"; Rec."Legacy Title")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the honorific legacy title.';
                }
                field("Induction Date"; Rec."Induction Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of induction.';
                }
                field("Total Seasons"; Rec."Total Seasons")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total number of seasons competed.';
                }
                field("Total Matches"; Rec."Total Matches")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total number of matches fought.';
                }
                field("Total Wins"; Rec."Total Wins")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total number of wins.';
                }
                field("Peak Qualifications"; Rec."Peak Qualifications")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of Peak championship qualifications.';
                }
                field("Peak Championships"; Rec."Peak Championships")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of Peak championships won.';
                }
                field("Career Highlights"; Rec."Career Highlights")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the career highlights and legendary moments.';
                }
                field("Legendary Matches"; Rec."Legendary Matches")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies legendary match descriptions.';
                }
                field("Narrative Tags"; Rec."Narrative Tags")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies storyline tags associated with this entry.';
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
}
