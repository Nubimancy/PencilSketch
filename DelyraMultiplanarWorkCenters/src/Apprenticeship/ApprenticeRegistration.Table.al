namespace Nubimancy.MultiPlanar.Apprenticeship;

using Nubimancy.CoreFoundation.Guild;

table 59006 ApprenticeRegistration
{
    Caption = 'Apprentice Registration';
    DataClassification = CustomerContent;
    LookupPageId = ApprenticeRegistrationCard;
    DrillDownPageId = ApprenticeRegistrationCard;

    fields
    {
        field(1; RegistrationNo; Code[20])
        {
            Caption = 'Registration No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique registration number for this apprenticeship.';
        }
        field(2; GuildMemberNo; Code[20])
        {
            Caption = 'Guild Member No.';
            TableRelation = GuildMember."Member No.";
            ToolTip = 'Specifies the guild member enrolled as an apprentice.';

            trigger OnValidate()
            var
                GuildMember: Record GuildMember;
            begin
                if GuildMember.Get(Rec.GuildCode, Rec.GuildMemberNo) then
                    Rec.ApprenticeName := GuildMember.MemberName;
            end;
        }
        field(3; GuildCode; Code[20])
        {
            Caption = 'Guild Code';
            TableRelation = Guild.Code;
            ToolTip = 'Specifies the guild the apprentice belongs to.';
        }
        field(4; ApprenticeName; Text[100])
        {
            Caption = 'Apprentice Name';
            ToolTip = 'Specifies the name of the apprentice (auto-filled from guild member).';
        }
        field(10; SupervisorEnchanterNo; Code[20])
        {
            Caption = 'Supervisor Enchanter No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource record of the supervising enchanter.';
        }
        field(11; SupervisorName; Text[100])
        {
            Caption = 'Supervisor Name';
            ToolTip = 'Specifies the name of the supervising enchanter.';
        }
        field(20; ProgrammeTier; Enum ApprenticeProgrammeTier)
        {
            Caption = 'Programme Tier';
            ToolTip = 'Specifies the tier of the apprenticeship programme (Foundational, Journeyman, Advanced, Master).';
        }
        field(30; StartDate; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the start date of the apprenticeship.';
        }
        field(31; ExpectedCompletion; Date)
        {
            Caption = 'Expected Completion';
            ToolTip = 'Specifies the expected completion date of the apprenticeship.';

            trigger OnValidate()
            begin
                if (Rec.ExpectedCompletion <> 0D) and (Rec.StartDate <> 0D) then
                    if Rec.ExpectedCompletion <= Rec.StartDate then
                        Error(ExpectedCompletionBeforeStartErr, Rec.FieldCaption(ExpectedCompletion), Rec.FieldCaption(StartDate));
            end;
        }
        field(32; ActualCompletionDate; Date)
        {
            Caption = 'Actual Completion Date';
            ToolTip = 'Specifies the date the apprentice actually completed the programme.';
        }
        field(40; Status; Enum ApprenticeStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the apprenticeship.';
        }
        field(50; CertificationCode; Code[20])
        {
            Caption = 'Certification Code';
            TableRelation = GuildCertification."Code";
            ToolTip = 'Specifies the guild certification awarded upon programme completion.';
        }
        field(51; CertificationIssued; Boolean)
        {
            Caption = 'Certification Issued';
            ToolTip = 'Specifies whether the completion certification has been issued in NimbusCore.';
            Editable = false;
        }
        field(60; TotalSupervisionHours; Decimal)
        {
            Caption = 'Total Supervision Hours';
            FieldClass = FlowField;
            CalcFormula = sum(PocketDimensionSupervisionLog.HoursWorked where(RegistrationNo = field(RegistrationNo)));
            Editable = false;
            DecimalPlaces = 1 : 2;
            ToolTip = 'Specifies the total hours worked in pocket dimension supervision sessions.';
        }
        field(61; ProgressionStagesCompleted; Integer)
        {
            Caption = 'Progression Stages Completed';
            FieldClass = FlowField;
            CalcFormula = count(ApprenticeProgressionRecord where(RegistrationNo = field(RegistrationNo)));
            Editable = false;
            ToolTip = 'Specifies the number of progression stages completed.';
        }
    }

    keys
    {
        key(PK; RegistrationNo)
        {
            Clustered = true;
        }
        key(ByMember; GuildCode, GuildMemberNo)
        {
        }
        key(ByStatus; Status)
        {
        }
        key(BySupervisor; SupervisorEnchanterNo)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; RegistrationNo, ApprenticeName, ProgrammeTier, Status)
        {
        }
    }

    var
        ExpectedCompletionBeforeStartErr: Label '%1 must be after %2.', Comment = '%1 = Expected Completion field caption, %2 = Start Date field caption';
}
