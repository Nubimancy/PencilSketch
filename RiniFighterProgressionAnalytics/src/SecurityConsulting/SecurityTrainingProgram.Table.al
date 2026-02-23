namespace Nubimancy.FighterProgression.SecurityConsulting;

table 54019 SecurityTrainingProgram
{
    Caption = 'Security Training Program';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ProgramNo.; Code[20])
        {
            Caption = 'Program No.';
            ToolTip = 'Specifies the unique identifier for this security training program.';
        }
        field(2; ProgramName; Text[100])
        {
            Caption = 'Program Name';
            ToolTip = 'Specifies the name of the security training program.';
        }
        field(3; TargetAudience; Text[100])
        {
            Caption = 'Target Audience';
            ToolTip = 'Specifies the intended audience for this program (e.g., Event Staff, Caravan Guards, Venue Security, General Personnel).';
        }
        field(10; DurationDays; Integer)
        {
            Caption = 'Duration Days';
            MinValue = 1;
            ToolTip = 'Specifies the total duration of the program in days.';
        }
        field(11; Capacity; Integer)
        {
            Caption = 'Capacity';
            MinValue = 1;
            ToolTip = 'Specifies the maximum number of participants per program run.';
        }
        field(12; PricePerParticipant; Decimal)
        {
            Caption = 'Price Per Participant';
            DecimalPlaces = 2;
            MinValue = 0;
            ToolTip = 'Specifies the fee charged per participant.';
        }
        field(13; CurrencyCode; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency.Code;
            ToolTip = 'Specifies the currency for the program fee.';
        }
        field(20; EnrolledCount; Integer)
        {
            Caption = 'Enrolled Count';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count(SecurityTrainingEnrolment where(ProgramNo. = field(ProgramNo.),
                                                               Passed = filter(false | true)));
            ToolTip = 'Specifies the total number of participants enrolled.';
        }
        field(21; PassedCount; Integer)
        {
            Caption = 'Passed Count';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count(SecurityTrainingEnrolment where(ProgramNo. = field(ProgramNo.),
                                                               Passed = const(true)));
            ToolTip = 'Specifies the number of participants who have passed the program.';
        }
        field(30; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the security training program.';
        }
        field(31; LearningObjectives; Text[250])
        {
            Caption = 'Learning Objectives';
            ToolTip = 'Specifies the key learning objectives for this program.';
        }
        field(40; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Draft,Active,Discontinued;
            OptionCaption = 'Draft,Active,Discontinued';
            ToolTip = 'Specifies the status of the security training program.';
        }
        field(41; LeadInstructorNo.; Code[20])
        {
            Caption = 'Lead Instructor No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the lead instructor.';
        }
        field(42; LeadInstructorName; Text[100])
        {
            Caption = 'Lead Instructor Name';
            ToolTip = 'Specifies the name of the lead instructor.';
            Editable = false;
        }
    }

    keys
    {
        key(PK; ProgramNo.)
        {
            Clustered = true;
        }
        key(StatusKey; Status)
        {
        }
        key(AudienceKey; TargetAudience, Status)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ProgramNo., ProgramName, TargetAudience, DurationDays, Status)
        {
        }
    }

    trigger OnInsert()
    begin
        if ProgramNo. = '' then
            ProgramNo. := NoSeriesMgt.GetNextNo('SECTRN', WorkDate(), true);
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
