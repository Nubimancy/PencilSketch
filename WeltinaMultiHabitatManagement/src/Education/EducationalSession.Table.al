namespace Nubimancy.MultiHabitat.Education;

using Nubimancy.MultiHabitat.Habitat;

table 58005 EducationalSession
{
    Caption = 'Educational Session';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this session.';
        }
        field(2; ProgramCode; Code[20])
        {
            Caption = 'Program Code';
            TableRelation = "Educational Program Template".Code;
            ToolTip = 'Specifies the educational program template for this session.';
        }
        field(3; PartnershipCode; Code[20])
        {
            Caption = 'Partnership Code';
            TableRelation = "Educational Partnership".Code;
            ToolTip = 'Specifies the institutional partnership for this session.';
        }
        field(10; SessionDate; Date)
        {
            Caption = 'Session Date';
            ToolTip = 'Specifies the scheduled date for this session.';
        }
        field(11; StartTime; Time)
        {
            Caption = 'Start Time';
            ToolTip = 'Specifies the scheduled start time.';
        }
        field(12; EndTime; Time)
        {
            Caption = 'End Time';
            ToolTip = 'Specifies the scheduled end time.';
        }
        field(20; No.ofParticipants; Integer)
        {
            Caption = 'No. of Participants';
            MinValue = 0;
            ToolTip = 'Specifies the number of participants registered.';
        }
        field(21; HabitatCode; Code[20])
        {
            Caption = 'Habitat Code';
            TableRelation = "Habitat Profile".Code;
            ToolTip = 'Specifies the habitat used for this session.';
        }
        field(30; InstructorName; Text[100])
        {
            Caption = 'Instructor Name';
            ToolTip = 'Specifies the name of the session instructor.';
        }
        field(40; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Scheduled,InProgress,Completed,Cancelled;
            OptionCaption = 'Scheduled,In Progress,Completed,Cancelled';
            ToolTip = 'Specifies the status of this session.';
        }
        field(50; Pre-AssessmentScore; Decimal)
        {
            Caption = 'Pre-Assessment Score';
            DecimalPlaces = 1;
            MinValue = 0;
            ToolTip = 'Specifies the average pre-session assessment score.';
        }
        field(51; Post-AssessmentScore; Decimal)
        {
            Caption = 'Post-Assessment Score';
            DecimalPlaces = 1;
            MinValue = 0;
            ToolTip = 'Specifies the average post-session assessment score.';
        }
        field(52; ImpactScore; Decimal)
        {
            Caption = 'Impact Score';
            DecimalPlaces = 1;
            Editable = false;
            ToolTip = 'Specifies the educational impact score (post minus pre assessment).';
        }
        field(60; CreaturesAvailable; Boolean)
        {
            Caption = 'Creatures Available';
            Editable = false;
            ToolTip = 'Specifies whether creatures are confirmed available for this session.';
        }
        field(61; AvailabilityNotes; Text[250])
        {
            Caption = 'Availability Notes';
            ToolTip = 'Specifies any notes about creature availability for this session.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(DateKey; "Session Date")
        {
        }
        key(PartnershipKey; "Partnership Code", "Session Date")
        {
        }
        key(ProgramKey; "Program Code")
        {
        }
    }

    trigger OnInsert()
    begin
        CalculateImpactScore();
    end;

    trigger OnModify()
    begin
        CalculateImpactScore();
    end;

    local procedure CalculateImpactScore()
    begin
        "Impact Score" := "Post-Assessment Score" - "Pre-Assessment Score";
    end;
}
