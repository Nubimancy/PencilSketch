namespace Nubimancy.SportsBroadcasting.Narrative;

page 55034 "Hall of Fame"
{
    Caption = 'Hall of Fame';
    PageType = List;
    SourceTable = "Hall of Fame Entry";
    ApplicationArea = All;
    UsageCategory = Tasks;
    CardPageId = "Hall of Fame Entry Card";

    layout
    {
        area(Content)
        {
            repeater(EntriesGroup)
            {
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
                field("Induction Date"; Rec."Induction Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this entry was inducted.';
                }
                field("Achievement Summary"; Rec."Achievement Summary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a summary of achievements.';
                }
                field("Championship Wins"; Rec."Championship Wins")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of championships won.';
                }
                field("Total Seasons"; Rec."Total Seasons")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total number of seasons competed.';
                }
                field("Featured Entry"; Rec."Featured Entry")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this is a featured entry.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ViewFeatured)
            {
                ApplicationArea = All;
                Caption = 'View Featured Entries';
                ToolTip = 'Show only featured Hall of Fame entries.';
                Image = ShowSelected;

                trigger OnAction()
                begin
                    Rec.SetRange("Featured Entry", true);
                    CurrPage.Update(false);
                end;
            }
            action(ViewAllEntries)
            {
                ApplicationArea = All;
                Caption = 'View All Entries';
                ToolTip = 'Show all Hall of Fame entries.';
                Image = ShowList;

                trigger OnAction()
                begin
                    Rec.Reset();
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
