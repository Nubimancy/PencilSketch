namespace Nubimancy.MultiPlanar.Apprenticeship;

using Nubimancy.MultiPlanar.Foundation;

table 59008 PocketDimensionSupervisionLog
{
    Caption = 'Pocket Dimension Supervision Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; LogEntryNo; Integer)
        {
            Caption = 'Log Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this supervision session.';
        }
        field(2; RegistrationNo; Code[20])
        {
            Caption = 'Registration No.';
            NotBlank = true;
            TableRelation = ApprenticeRegistration.RegistrationNo;
            ToolTip = 'Specifies the apprentice registration this session belongs to.';
        }
        field(10; SupervisionDate; Date)
        {
            Caption = 'Supervision Date';
            ToolTip = 'Specifies the real-world date of the supervision session.';
        }
        field(11; WorkCentreCode; Code[20])
        {
            Caption = 'Work Centre Code';
            TableRelation = "Dimensional Work Center".Code;
            ToolTip = 'Specifies the dimensional work centre where the session took place.';
        }
        field(20; HoursWorked; Decimal)
        {
            Caption = 'Hours Worked';
            MinValue = 0;
            DecimalPlaces = 1 : 2;
            ToolTip = 'Specifies the real-world hours the apprentice worked in the pocket dimension during this session.';

            trigger OnValidate()
            var
                DimWorkCenter: Record "Dimensional Work Center";
            begin
                // Warn if the session exceeds the work centre''s daily staff safety limit
                if Rec.WorkCentreCode <> '' then
                    if DimWorkCenter.Get(Rec.WorkCentreCode) then
                        if Rec.HoursWorked > DimWorkCenter.MaxStaffHoursPerDay then
                            Message(ExceedsSafetyLimitMsg, Rec.FieldCaption(HoursWorked), DimWorkCenter.MaxStaffHoursPerDay);
            end;
        }
        field(30; SupervisorSignOff; Boolean)
        {
            Caption = 'Supervisor Sign-off';
            ToolTip = 'Specifies whether the supervising enchanter has signed off this session.';
        }
        field(31; SignOffDate; Date)
        {
            Caption = 'Sign-off Date';
            ToolTip = 'Specifies the date the supervisor signed off on this session.';
        }
        field(40; SessionNotes; Text[500])
        {
            Caption = 'Session Notes';
            ToolTip = 'Specifies notes recorded during the supervision session.';
        }
    }

    keys
    {
        key(PK; LogEntryNo)
        {
            Clustered = true;
        }
        key(ByRegistration; RegistrationNo, SupervisionDate)
        {
        }
        key(ByWorkCentre; WorkCentreCode, SupervisionDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; LogEntryNo, RegistrationNo, SupervisionDate, WorkCentreCode)
        {
        }
    }

    var
        ExceedsSafetyLimitMsg: Label '%1 exceeds the work centre safety limit of %2 real-world hours per day. Health monitoring is recommended.', Comment = '%1 = Hours Worked field caption, %2 = Max staff hours';
}
