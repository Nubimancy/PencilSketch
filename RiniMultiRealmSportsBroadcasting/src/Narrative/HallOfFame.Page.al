namespace Nubimancy.SportsBroadcasting.Narrative;

page 55034 "Hall of Fame"
{
    Caption = 'Hall of Fame';
    PageType = List;
    AboutTitle = 'Browse Hall of Fame Inductees';
    AboutText = 'View Hall of Fame entries with inductee achievements, championship records, career statistics, featured entries, and historical fighter legacies for fan engagement content.';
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
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                }
                field("Inductee Name"; Rec."Inductee Name")
                {
                    ApplicationArea = All;
                }
                field("Induction Date"; Rec."Induction Date")
                {
                    ApplicationArea = All;
                }
                field("Achievement Summary"; Rec."Achievement Summary")
                {
                    ApplicationArea = All;
                }
                field("Championship Wins"; Rec."Championship Wins")
                {
                    ApplicationArea = All;
                }
                field("Total Seasons"; Rec."Total Seasons")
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
