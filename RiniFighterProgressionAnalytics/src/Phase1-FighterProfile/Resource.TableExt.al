namespace Nubimancy.FighterProgression.FighterProfile;

tableextension 54000 "Resource Fighter Ext" extends Resource
{
    fields
    {
        field(54000; "Career Stage"; Enum "Career Stage")
        {
            Caption = 'Career Stage';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current career stage of the fighter.';
        }
        field(54001; "Total Matches"; Integer)
        {
            Caption = 'Total Matches';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the total number of matches fought.';
            MinValue = 0;
        }
        field(54002; "Total Wins"; Integer)
        {
            Caption = 'Total Wins';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the total number of wins.';
            MinValue = 0;
        }
        field(54003; "Total Losses"; Integer)
        {
            Caption = 'Total Losses';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the total number of losses.';
            MinValue = 0;
        }
        field(54004; "Win Rate %"; Decimal)
        {
            Caption = 'Win Rate %';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the overall win rate percentage.';
            DecimalPlaces = 2;
            MinValue = 0;
            MaxValue = 100;
            Editable = false;
        }
        field(54005; "Overall Skill Level"; Enum "Skill Level")
        {
            Caption = 'Overall Skill Level';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the overall assessed skill level of the fighter.';
        }
        field(54006; "Fighting Style"; Text[100])
        {
            Caption = 'Fighting Style';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the primary cultural fighting style of the fighter.';
        }
        field(54007; "Cultural Tradition"; Text[100])
        {
            Caption = 'Cultural Tradition';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the cultural fighting tradition (e.g., Dwarven, Elven, Nomadic).';
        }
        field(54008; "Active Injuries"; Integer)
        {
            Caption = 'Active Injuries';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the number of currently active injuries.';
            MinValue = 0;
            Editable = false;
        }
        field(54009; "Clearance Status"; Enum "Clearance Status")
        {
            Caption = 'Clearance Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current medical clearance status.';
        }
        field(54010; "Has Mentor"; Boolean)
        {
            Caption = 'Has Mentor';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the fighter currently has an assigned mentor.';
        }
        field(54011; "Is Mentor"; Boolean)
        {
            Caption = 'Is Mentor';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this fighter serves as a mentor.';
        }
        field(54012; "Mentor Resource No."; Code[20])
        {
            Caption = 'Mentor Resource No.';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the assigned mentor.';
        }
        field(54013; "Career Start Date"; Date)
        {
            Caption = 'Career Start Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date the fighter began their arena career.';
        }
        field(54014; "Qualification Rank"; Integer)
        {
            Caption = 'Qualification Rank';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current qualification ranking.';
            MinValue = 0;
        }
        field(54015; "Normalized Performance Score"; Decimal)
        {
            Caption = 'Normalized Performance Score';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the overall normalized performance score across all arenas.';
            DecimalPlaces = 2;
            Editable = false;
        }
    }
}
