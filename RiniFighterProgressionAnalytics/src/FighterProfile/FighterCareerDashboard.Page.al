namespace Nubimancy.FighterProgression.FighterProfile;

page 54000 "Fighter Career Dashboard"
{
    ApplicationArea = All;
    Caption = 'Fighter Career Dashboard';
    PageType = Card;
    AboutTitle = 'View Comprehensive Fighter Career Profile';
    AboutText = 'Access complete fighter analytics including career stage, combat style, match records, performance scores, health status, and mentorship assignments for progression tracking.';
    SourceTable = Resource;
    UsageCategory = Documents;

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
                    ToolTip = 'Specifies the resource number of the fighter.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the fighter.';
                }
                field("Career Stage"; Rec."Career Stage")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current career stage of the fighter.';
                }
                field("Career Start Date"; Rec."Career Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the fighter began their arena career.';
                }
                field("Qualification Rank"; Rec."Qualification Rank")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current qualification ranking.';
                }
            }
            group("Combat Profile")
            {
                Caption = 'Combat Profile';

                field("Fighting Style"; Rec."Fighting Style")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary cultural fighting style of the fighter.';
                }
                field("Cultural Tradition"; Rec."Cultural Tradition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cultural fighting tradition.';
                }
                field("Overall Skill Level"; Rec."Overall Skill Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the overall assessed skill level.';
                }
            }
            group("Match Record")
            {
                Caption = 'Match Record';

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
                field("Total Losses"; Rec."Total Losses")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total number of losses.';
                }
                field("Win Rate %"; Rec."Win Rate %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the overall win rate percentage.';
                }
                field("Normalized Performance Score"; Rec."Normalized Performance Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the overall normalized performance score.';
                }
            }
            group("Health Status")
            {
                Caption = 'Health Status';

                field("Active Injuries"; Rec."Active Injuries")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of currently active injuries.';
                }
                field("Clearance Status"; Rec."Clearance Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current medical clearance status.';
                }
            }
            group(Mentorship)
            {
                Caption = 'Mentorship';

                field("Has Mentor"; Rec."Has Mentor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the fighter currently has an assigned mentor.';
                }
                field("Mentor Resource No."; Rec."Mentor Resource No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the resource number of the assigned mentor.';
                }
                field("Is Mentor"; Rec."Is Mentor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this fighter serves as a mentor.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(PerformanceAnalytics)
            {
                ApplicationArea = All;
                Caption = 'Performance Analytics';
                Image = AnalysisView;
                RunObject = page "Perf. Analytics Workspace";
                ToolTip = 'View cross-arena performance analytics for this fighter.';
            }
            action(SkillDevelopment)
            {
                ApplicationArea = All;
                Caption = 'Skill Development';
                Image = Skills;
                RunObject = page "Skill Development Planner";
                ToolTip = 'View skill gap analysis and training recommendations.';
            }
            action(InjuryManagement)
            {
                ApplicationArea = All;
                Caption = 'Injury Management';
                Image = ServiceSetup;
                RunObject = page "Injury Medical Management";
                ToolTip = 'View injury history and medical clearance status.';
            }
            action(MentorshipMgt)
            {
                ApplicationArea = All;
                Caption = 'Mentorship';
                Image = TeamSales;
                RunObject = page "Mentorship Management";
                ToolTip = 'View and manage mentorship assignments.';
            }
            action(CareerTransition)
            {
                ApplicationArea = All;
                Caption = 'Career Transition';
                Image = Change;
                RunObject = page "Career Transition Planner";
                ToolTip = 'View career transition planning and placement.';
            }
        }
        area(Promoted)
        {
            actionref(PerformanceAnalyticsRef; PerformanceAnalytics) { }
            actionref(SkillDevelopmentRef; SkillDevelopment) { }
            actionref(InjuryManagementRef; InjuryManagement) { }
        }
    }
}
