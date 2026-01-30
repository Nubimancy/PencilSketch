namespace Nubimancy.FighterProgression.Mentorship;

using Nubimancy.FighterProgression.FighterProfile;

table 54005 "Mentorship Assignment"
{
    Caption = 'Mentorship Assignment';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this mentorship assignment.';
        }
        field(2; "Mentor Resource No."; Code[20])
        {
            Caption = 'Mentor Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the mentor fighter.';
        }
        field(3; "Mentor Name"; Text[100])
        {
            Caption = 'Mentor Name';
            ToolTip = 'Specifies the name of the mentor.';
            Editable = false;
        }
        field(4; "Mentee Resource No."; Code[20])
        {
            Caption = 'Mentee Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the mentee fighter.';
        }
        field(5; "Mentee Name"; Text[100])
        {
            Caption = 'Mentee Name';
            ToolTip = 'Specifies the name of the mentee.';
            Editable = false;
        }
        field(10; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the date the mentorship began.';
        }
        field(11; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the date the mentorship ended or is scheduled to end.';
        }
        field(12; "Is Active"; Boolean)
        {
            Caption = 'Is Active';
            ToolTip = 'Specifies whether this mentorship is currently active.';
        }
        field(20; "Combat Style Focus"; Text[100])
        {
            Caption = 'Combat Style Focus';
            ToolTip = 'Specifies the combat style focus of this mentorship.';
        }
        field(21; Specialization; Text[100])
        {
            Caption = 'Specialization';
            ToolTip = 'Specifies the specialization area for this mentorship.';
        }
        field(22; "Mentorship Goal"; Text[250])
        {
            Caption = 'Mentorship Goal';
            ToolTip = 'Specifies the primary goal of this mentorship.';
        }
        field(23; "Cross-Cultural"; Boolean)
        {
            Caption = 'Cross-Cultural';
            ToolTip = 'Specifies whether this is a cross-cultural mentorship across fighting traditions.';
        }
        field(24; "Cultural Style Note"; Text[250])
        {
            Caption = 'Cultural Style Note';
            ToolTip = 'Specifies notes about cultural style preservation or cross-training.';
        }
        field(30; "Matching Score %"; Decimal)
        {
            Caption = 'Matching Score %';
            DecimalPlaces = 2;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the mentor-mentee matching score percentage.';
        }
        field(31; "Mentee Start Rank"; Integer)
        {
            Caption = 'Mentee Start Rank';
            ToolTip = 'Specifies the mentee qualification rank at mentorship start.';
            MinValue = 0;
        }
        field(32; "Mentee Current Rank"; Integer)
        {
            Caption = 'Mentee Current Rank';
            ToolTip = 'Specifies the mentee current qualification rank.';
            MinValue = 0;
        }
        field(33; "Advancement Rate"; Decimal)
        {
            Caption = 'Advancement Rate';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the mentee rank advancement (start rank - current rank = positions gained).';
            Editable = false;
        }
        field(34; "Peer Average Advancement"; Decimal)
        {
            Caption = 'Peer Average Advancement';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the peer average advancement rate for non-mentored fighters.';
        }
        field(35; "Effectiveness Score %"; Decimal)
        {
            Caption = 'Effectiveness Score %';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the mentorship effectiveness (advancement rate / peer average x 100).';
            Editable = false;
        }
        field(40; "Compensation Amount"; Decimal)
        {
            Caption = 'Compensation Amount';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the mentor compensation amount.';
        }
        field(41; "Compensation Currency"; Code[10])
        {
            Caption = 'Compensation Currency';
            ToolTip = 'Specifies the currency for mentor compensation.';
        }
        field(42; "Compensation Frequency"; Text[20])
        {
            Caption = 'Compensation Frequency';
            ToolTip = 'Specifies the compensation frequency (Monthly, Per Session, Milestone-Based).';
        }
        field(50; "Milestones Completed"; Integer)
        {
            Caption = 'Milestones Completed';
            ToolTip = 'Specifies the number of milestones completed in this mentorship.';
            MinValue = 0;
        }
        field(51; "Milestones Total"; Integer)
        {
            Caption = 'Milestones Total';
            ToolTip = 'Specifies the total number of milestones for this mentorship.';
            MinValue = 0;
        }
        field(52; "Progress Notes"; Text[250])
        {
            Caption = 'Progress Notes';
            ToolTip = 'Specifies notes on mentorship progress.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(MentorKey; "Mentor Resource No.", "Is Active")
        {
        }
        key(MenteeKey; "Mentee Resource No.", "Is Active")
        {
        }
        key(EffectivenessKey; "Effectiveness Score %")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Mentor Name", "Mentee Name", "Is Active", "Matching Score %")
        {
        }
    }
}
