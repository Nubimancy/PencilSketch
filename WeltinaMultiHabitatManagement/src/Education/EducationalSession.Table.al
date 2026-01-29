namespace Nubimancy.MultiHabitat.Education;

using Nubimancy.MultiHabitat.Habitat;

table 58005 "Educational Session"
{
    Caption = 'Educational Session';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this session.';
        }
        field(2; "Program Code"; Code[20])
        {
            Caption = 'Program Code';
            TableRelation = "Educational Program Template".Code;
            ToolTip = 'Specifies the educational program template for this session.';
        }
        field(3; "Partnership Code"; Code[20])
        {
            Caption = 'Partnership Code';
            TableRelation = "Educational Partnership".Code;
            ToolTip = 'Specifies the institutional partnership for this session.';
        }
        field(10; "Session Date"; Date)
        {
            Caption = 'Session Date';
            ToolTip = 'Specifies the scheduled date for this session.';
        }
        field(11; "Start Time"; Time)
        {
            Caption = 'Start Time';
            ToolTip = 'Specifies the scheduled start time.';
        }
        field(12; "End Time"; Time)
        {
            Caption = 'End Time';
            ToolTip = 'Specifies the scheduled end time.';
        }
        field(20; "No. of Participants"; Integer)
        {
            Caption = 'No. of Participants';
            MinValue = 0;
            ToolTip = 'Specifies the number of participants registered.';
        }
        field(21; "Habitat Code"; Code[20])
        {
            Caption = 'Habitat Code';
            TableRelation = "Habitat Profile".Code;
            ToolTip = 'Specifies the habitat used for this session.';
        }
        field(30; "Instructor Name"; Text[100])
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
        field(50; "Pre-Assessment Score"; Decimal)
        {
            Caption = 'Pre-Assessment Score';
            DecimalPlaces = 1;
            MinValue = 0;
            ToolTip = 'Specifies the average pre-session assessment score.';
        }
        field(51; "Post-Assessment Score"; Decimal)
        {
            Caption = 'Post-Assessment Score';
            DecimalPlaces = 1;
            MinValue = 0;
            ToolTip = 'Specifies the average post-session assessment score.';
        }
        field(52; "Impact Score"; Decimal)
        {
            Caption = 'Impact Score';
            DecimalPlaces = 1;
            Editable = false;
            ToolTip = 'Specifies the educational impact score (post minus pre assessment).';
        }
        field(60; "Creatures Available"; Boolean)
        {
            Caption = 'Creatures Available';
            Editable = false;
            ToolTip = 'Specifies whether creatures are confirmed available for this session.';
        }
        field(61; "Availability Notes"; Text[250])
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
