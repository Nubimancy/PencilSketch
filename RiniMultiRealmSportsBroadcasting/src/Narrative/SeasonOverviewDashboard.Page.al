namespace Nubimancy.SportsBroadcasting.Narrative;

page 55030 "Season Overview Dashboard"
{
    Caption = 'Season Overview Dashboard';
    PageType = Card;
    AboutTitle = 'View Season-Wide Broadcasting Overview';
    AboutText = 'Access trending storylines, upcoming events across all arenas, championship rankings, and fan engagement metrics for comprehensive season broadcasting coordination.';
    ApplicationArea = All;
    UsageCategory = Tasks;
    SourceTable = "Season Narrative";

    layout
    {
        area(Content)
        {
            group(Overview)
            {
                Caption = 'Season Overview';

                field(CurrentSeasonInfo; CurrentSeasonText)
                {
                    ApplicationArea = All;
                    Caption = 'Current Season';
                    ToolTip = 'Specifies the current season information.';
                    Editable = false;
                    MultiLine = true;
                }
            }
            group(TrendingNarratives)
            {
                Caption = 'Trending Storylines';

                part(TrendingList; "Season Narratives List")
                {
                    ApplicationArea = All;
                    SubPageView = where(Trending = const(true), Status = const(Active));
                }
            }
            group(UpcomingEvents)
            {
                Caption = 'Upcoming Events Across All Arenas';

                field(UpcomingEventsInfo; UpcomingEventsText)
                {
                    ApplicationArea = All;
                    Caption = 'Next 7 Days';
                    ToolTip = 'Specifies upcoming events across all arenas.';
                    Editable = false;
                    MultiLine = true;
                }
            }
            group(Rankings)
            {
                Caption = 'Championship Rankings';

                field(RankingsInfo; RankingsText)
                {
                    ApplicationArea = All;
                    Caption = 'Top Fighters';
                    ToolTip = 'Specifies the current championship rankings.';
                    Editable = false;
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(RefreshDashboard)
            {
                ApplicationArea = All;
                Caption = 'Refresh Dashboard';
                ToolTip = 'Refresh all dashboard data.';
                Image = Refresh;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    DashboardRefreshedMsg: Label 'Dashboard refreshed.';
                begin
                    LoadDashboardData();
                    CurrPage.Update(false);
                    Message(DashboardRefreshedMsg);
                end;
            }
            action(ViewAllNarratives)
            {
                ApplicationArea = All;
                Caption = 'View All Storylines';
                ToolTip = 'View all season narratives and storylines.';
                Image = ViewDetails;
                RunObject = page "Season Narratives List";
            }
            action(ViewEngagementMetrics)
            {
                ApplicationArea = All;
                Caption = 'Fan Engagement Analytics';
                ToolTip = 'View detailed fan engagement analytics.';
                Image = Statistics;
                RunObject = page "Fan Engagement Analytics";
            }
            action(BroadcastConsole)
            {
                ApplicationArea = All;
                Caption = 'Broadcast Management';
                ToolTip = 'Open broadcast management console.';
                Image = SendTo;
                RunObject = page "Broadcast Management Console";
            }
        }
    }

    var
        CurrentSeasonText: Text;
        UpcomingEventsText: Text;
        RankingsText: Text;

    trigger OnOpenPage()
    begin
        LoadDashboardData();
    end;

    local procedure LoadDashboardData()
    begin
        CurrentSeasonText := 'Season 2026\Active Tournaments: 5\Total Fighters: 200+\Peak Championship: Qualification Phase';
        UpcomingEventsText := 'Volcanic Arena Championship - Round 2 (Tomorrow)\Desert Storm Finals (3 days)\Azure Cove Qualifier (5 days)';
        RankingsText := '1. Ironhand (2,500 pts)\2. Flamefist (2,350 pts)\3. Shadowstrike (2,200 pts)\4. Frostblade (2,150 pts)\5. Stormcaller (2,100 pts)';
    end;
}
