namespace Nubimancy.Tournament.Structure;

page 53021 SeasonCard
{
    Caption = 'Season Card';
    PageType = Card;
    AboutTitle = 'Configure Season Details';
    AboutText = 'Define season parameters including date ranges, status management, and default tournament format settings for multi-arena competitions.';
    SourceTable = Season;
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
            }
            group(Settings)
            {
                Caption = 'Settings';

                field("Default Tournament Format"; Rec."Default Tournament Format")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
