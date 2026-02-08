namespace Nubimancy.TavernNetwork.CaskwardenHub;

page 63031 "Caskwarden Profile Card"
{
    ApplicationArea = All;
    Caption = 'Caskwarden Profile Card';
    PageType = Card;
    AboutTitle = 'About Caskwarden Profile';
    AboutText = 'Manage Caskwarden details including hub location, territory description, taverns managed, performance ratings, overall scores, and review history for territory management.';
    SourceTable = Resource;
    SourceTableView = where("Is Caskwarden" = const(true));

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Caskwarden resource number.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the Caskwarden.';
                }
                field("Hub Location Code"; Rec."Hub Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the hub location managed by this Caskwarden.';
                }
                field("Territory Description"; Rec."Territory Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the territory and responsibility area.';
                }
                field("Taverns Managed"; Rec."Taverns Managed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of taverns in this territory.';
                }
            }
            group(Performance)
            {
                Caption = 'Performance';

                field("Current Rating"; Rec."Current Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current performance rating.';
                }
                field("Overall Performance Score"; Rec."Overall Performance Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the latest overall performance score.';
                }
                field("Last Review Date"; Rec."Last Review Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the most recent review.';
                }
            }
            part(PerformanceHistory; "Caskwarden Perf. Subpage")
            {
                ApplicationArea = All;
                Caption = 'Performance History';
                SubPageLink = "Resource No." = field("No.");
            }
        }
    }
}
