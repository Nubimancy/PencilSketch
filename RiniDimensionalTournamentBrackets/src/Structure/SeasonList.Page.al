namespace Nubimancy.Tournament.Structure;

page 53020 SeasonList
{
    Caption = 'Season List';
    PageType = List;
    AboutTitle = 'Browse Seasons';
    AboutText = 'View and manage tournament seasons including scheduling, status tracking, and default tournament configurations.';
    SourceTable = Season;
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Season Card";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Default Tournament Format"; Rec."Default Tournament Format")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
