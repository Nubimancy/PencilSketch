namespace Nubimancy.FighterProgression.Mentorship;

using Nubimancy.FighterProgression.FighterProfile;

table 54005 MentorshipAssignment
{
    Caption = 'Mentorship Assignment';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this mentorship assignment.';
        }
        field(2; MentorResourceNo.; Code[20])
        {
            Caption = 'Mentor Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the mentor fighter.';
        }
        field(3; MentorName; Text[100])
        {
            Caption = 'Mentor Name';
            ToolTip = 'Specifies the name of the mentor.';
            Editable = false;
        }
        field(4; MenteeResourceNo.; Code[20])
        {
            Caption = 'Mentee Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the mentee fighter.';
        }
        field(5; MenteeName; Text[100])
        {
            Caption = 'Mentee Name';
            ToolTip = 'Specifies the name of the mentee.';
            Editable = false;
        }
        field(10; StartDate; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the date the mentorship began.';
        }
        field(11; EndDate; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the date the mentorship ended or is scheduled to end.';
        }
        field(12; IsActive; Boolean)
        {
            Caption = 'Is Active';
            ToolTip = 'Specifies whether this mentorship is currently active.';
        }
        field(20; CombatStyleFocus; Enum CombatStyleFocus)
        {
            Caption = 'Combat Style Focus';
            ToolTip = 'Specifies the combat style focus of this mentorship (Close Combat, Grappling, etc.).';
        }
        field(21; Specialization; Text[100])
        {
            Caption = 'Specialization';
            ToolTip = 'Specifies the specialization area for this mentorship.';
        }
        field(22; MentorshipGoal; Text[250])
        {
            Caption = 'Mentorship Goal';
            ToolTip = 'Specifies the primary goal of this mentorship.';
        }
        field(23; "Cross-Cultural"; Boolean)
        {
            Caption = 'Cross-Cultural';
            ToolTip = 'Specifies whether this is a cross-cultural mentorship across fighting traditions.';
        }
        field(24; CulturalStyleNote; Text[250])
        {
            Caption = 'Cultural Style Note';
            ToolTip = 'Specifies notes about cultural style preservation or cross-training.';
        }
        field(30; MatchingScore%; Decimal)
        {
            Caption = 'Matching Score %';
            DecimalPlaces = 2;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the mentor-mentee matching score percentage.';
        }
        field(31; MenteeStartRank; Integer)
        {
            Caption = 'Mentee Start Rank';
            ToolTip = 'Specifies the mentee qualification rank at mentorship start.';
            MinValue = 0;
        }
        field(32; MenteeCurrentRank; Integer)
        {
            Caption = 'Mentee Current Rank';
            ToolTip = 'Specifies the mentee current qualification rank.';
            MinValue = 0;
        }
        field(33; AdvancementRate; Decimal)
        {
            Caption = 'Advancement Rate';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the mentee rank advancement (start rank - current rank = positions gained).';
            Editable = false;
        }
        field(34; PeerAverageAdvancement; Decimal)
        {
            Caption = 'Peer Average Advancement';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the peer average advancement rate for non-mentored fighters.';
        }
        field(35; EffectivenessScore%; Decimal)
        {
            Caption = 'Effectiveness Score %';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the mentorship effectiveness (advancement rate / peer average x 100).';
            Editable = false;
        }
        field(40; CompensationAmount; Decimal)
        {
            Caption = 'Compensation Amount';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the mentor compensation amount.';
        }
        field(41; CompensationCurrency; Code[10])
        {
            Caption = 'Compensation Currency';
            ToolTip = 'Specifies the currency for mentor compensation.';
        }
        field(42; CompensationFrequency; Enum CompensationFrequency)
        {
            Caption = 'Compensation Frequency';
            ToolTip = 'Specifies the compensation frequency (Monthly, Weekly, Per Session, Milestone-Based).';
        }
        field(50; MilestonesCompleted; Integer)
        {
            Caption = 'Milestones Completed';
            ToolTip = 'Specifies the number of milestones completed in this mentorship.';
            MinValue = 0;
        }
        field(51; MilestonesTotal; Integer)
        {
            Caption = 'Milestones Total';
            ToolTip = 'Specifies the total number of milestones for this mentorship.';
            MinValue = 0;
        }
        field(52; ProgressNotes; Text[250])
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
