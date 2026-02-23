namespace Nubimancy.FighterProgression.SecurityConsulting;

table 54021 SecurityTrainingEnrolment
{
    Caption = 'Security Training Enrolment';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EnrolmentNo.; Code[20])
        {
            Caption = 'Enrolment No.';
            ToolTip = 'Specifies the unique identifier for this training enrolment.';
        }
        field(2; ProgramNo.; Code[20])
        {
            Caption = 'Program No.';
            TableRelation = SecurityTrainingProgram.ProgramNo.;
            ToolTip = 'Specifies the security training program the participant is enrolled in.';

            trigger OnValidate()
            var
                Program: Record SecurityTrainingProgram;
            begin
                if Program.Get(ProgramNo.) then begin
                    ProgramName := Program.ProgramName;
                    FeeDue := Program.PricePerParticipant;
                    CurrencyCode := Program.CurrencyCode;
                end;
            end;
        }
        field(3; ProgramName; Text[100])
        {
            Caption = 'Program Name';
            ToolTip = 'Specifies the program name.';
            Editable = false;
        }
        field(10; ParticipantName; Text[100])
        {
            Caption = 'Participant Name';
            ToolTip = 'Specifies the name of the participant (non-fighter personnel).';
        }
        field(11; CustomerNo.; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the customer number for invoicing purposes.';
        }
        field(12; OrganisationName; Text[100])
        {
            Caption = 'Organisation Name';
            ToolTip = 'Specifies the organisation the participant represents.';
        }
        field(20; EnrolmentDate; Date)
        {
            Caption = 'Enrolment Date';
            ToolTip = 'Specifies the date of enrolment.';
        }
        field(21; CompletionDate; Date)
        {
            Caption = 'Completion Date';
            ToolTip = 'Specifies the date the participant completed the program.';
        }
        field(22; Passed; Boolean)
        {
            Caption = 'Passed';
            ToolTip = 'Specifies whether the participant passed the security training program.';
        }
        field(23; CertificateIssued; Boolean)
        {
            Caption = 'Certificate Issued';
            ToolTip = 'Specifies whether a completion certificate has been issued to the participant.';
        }
        field(30; FeeDue; Decimal)
        {
            Caption = 'Fee Due';
            DecimalPlaces = 2;
            MinValue = 0;
            ToolTip = 'Specifies the fee due for enrolment.';
        }
        field(31; FeePaid; Decimal)
        {
            Caption = 'Fee Paid';
            DecimalPlaces = 2;
            MinValue = 0;
            ToolTip = 'Specifies the fee amount paid.';
        }
        field(32; CurrencyCode; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency.Code;
            ToolTip = 'Specifies the enrolment fee currency.';
        }
        field(40; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes about this enrolment.';
        }
    }

    keys
    {
        key(PK; EnrolmentNo.)
        {
            Clustered = true;
        }
        key(ProgramKey; ProgramNo., Passed)
        {
        }
        key(ParticipantKey; ParticipantName, EnrolmentDate)
        {
        }
        key(CustomerKey; CustomerNo.)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; EnrolmentNo., ProgramNo., ParticipantName, EnrolmentDate, Passed)
        {
        }
    }

    trigger OnInsert()
    begin
        if EnrolmentNo. = '' then
            EnrolmentNo. := NoSeriesMgt.GetNextNo('SECENROL', WorkDate(), true);
        if EnrolmentDate = 0D then
            EnrolmentDate := WorkDate();
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
