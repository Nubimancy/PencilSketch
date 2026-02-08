namespace Nubimancy.FighterProgression.FighterProfile;

using Nubimancy.CoreFoundation.Cultural;

tableextension 54000 ResourceFighterExt extends Resource
{
    fields
    {
        field(54000; PTECareerStage; Enum CareerStage)
        {
            Caption = 'Career Stage';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current career stage of the fighter.';
        }
        field(54001; PTETotalMatches; Integer)
        {
            Caption = 'Total Matches';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the total number of matches fought.';
            MinValue = 0;
        }
        field(54002; PTETotalWins; Integer)
        {
            Caption = 'Total Wins';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the total number of wins.';
            MinValue = 0;
        }
        field(54003; PTETotalLosses; Integer)
        {
            Caption = 'Total Losses';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the total number of losses.';
            MinValue = 0;
        }
        field(54004; PTEWinRatePct; Decimal)
        {
            Caption = 'Win Rate %';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the overall win rate percentage.';
            DecimalPlaces = 2;
            MinValue = 0;
            MaxValue = 100;
            Editable = false;
        }
        field(54005; PTEOverallSkillLevel; Enum SkillLevel)
        {
            Caption = 'Overall Skill Level';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the overall assessed skill level of the fighter.';
        }
        field(54006; PTEFightingStyle; Enum FightingStyle)
        {
            Caption = 'Fighting Style';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the primary fighting style of the fighter (Close Combat, Long Range, Grappling, etc.).';
        }
        field(54007; PTECulturalTradition; Code[20])
        {
            Caption = 'Cultural Tradition';
            DataClassification = CustomerContent;
            TableRelation = CulturalTradition;
            ToolTip = 'Specifies the cultural fighting tradition (e.g., Dwarven, Elven, Nomadic).';
        }
        field(54008; PTEActiveInjuries; Integer)
        {
            Caption = 'Active Injuries';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the number of currently active injuries.';
            MinValue = 0;
            Editable = false;
        }
        field(54009; PTEClearanceStatus; Enum ClearanceStatus)
        {
            Caption = 'Clearance Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current medical clearance status.';
        }
        field(54010; PTEHasMentor; Boolean)
        {
            Caption = 'Has Mentor';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the fighter currently has an assigned mentor.';
        }
        field(54011; PTEIsMentor; Boolean)
        {
            Caption = 'Is Mentor';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this fighter serves as a mentor.';
        }
        field(54012; PTEMentorResourceNo; Code[20])
        {
            Caption = 'Mentor Resource No.';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the assigned mentor.';
        }
        field(54013; PTECareerStartDate; Date)
        {
            Caption = 'Career Start Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date the fighter began their arena career.';
        }
        field(54014; PTEQualificationRank; Integer)
        {
            Caption = 'Qualification Rank';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current qualification ranking.';
            MinValue = 0;
        }
        field(54015; PTENormalizedPerformanceScore; Decimal)
        {
            Caption = 'Normalized Performance Score';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the overall normalized performance score across all arenas.';
            DecimalPlaces = 2;
            Editable = false;
        }
    }
}
