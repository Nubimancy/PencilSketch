namespace Nubimancy.FighterProgression.TrainingCamps;

using Nubimancy.FighterProgression.FighterProfile;

table 54016 TrainingCampRegistration
{
    Caption = 'Training Camp Registration';
    DataClassification = CustomerContent;

    fields
    {
        field(1; RegistrationNo.; Code[20])
        {
            Caption = 'Registration No.';
            ToolTip = 'Specifies the unique identifier for this training camp registration.';
        }
        field(2; CampNo.; Code[20])
        {
            Caption = 'Camp No.';
            TableRelation = TrainingCamp.CampNo.;
            ToolTip = 'Specifies the training camp this registration belongs to.';

            trigger OnValidate()
            var
                Camp: Record TrainingCamp;
            begin
                if Camp.Get(CampNo.) then begin
                    CampName := Camp.CampName;
                    ArenaCode := Camp.ArenaCode;
                    ArenaName := Camp.ArenaName;
                    FeeDue := Camp.PricePerFighter;
                    CurrencyCode := Camp.CurrencyCode;
                end;
            end;
        }
        field(3; CampName; Text[100])
        {
            Caption = 'Camp Name';
            ToolTip = 'Specifies the name of the training camp.';
            Editable = false;
        }
        field(4; ArenaCode; Code[20])
        {
            Caption = 'Arena Code';
            ToolTip = 'Specifies the arena environment of the camp.';
            Editable = false;
        }
        field(5; ArenaName; Text[100])
        {
            Caption = 'Arena Name';
            ToolTip = 'Specifies the name of the arena.';
            Editable = false;
        }
        field(10; FighterNo.; Code[20])
        {
            Caption = 'Fighter No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the registering fighter.';
        }
        field(11; FighterName; Text[100])
        {
            Caption = 'Fighter Name';
            ToolTip = 'Specifies the name of the registering fighter.';
            Editable = false;
        }
        field(20; RegistrationDate; Date)
        {
            Caption = 'Registration Date';
            ToolTip = 'Specifies the date the fighter registered for the camp.';
        }
        field(21; FeeDue; Decimal)
        {
            Caption = 'Fee Due';
            DecimalPlaces = 2;
            MinValue = 0;
            ToolTip = 'Specifies the registration fee due for this fighter.';
        }
        field(22; FeePaid; Decimal)
        {
            Caption = 'Fee Paid';
            DecimalPlaces = 2;
            MinValue = 0;
            ToolTip = 'Specifies the amount of the registration fee already paid.';
        }
        field(23; CurrencyCode; Code[10])
        {
            Caption = 'Currency Code';
            ToolTip = 'Specifies the currency for the registration fee.';
            TableRelation = Currency.Code;
        }
        field(30; AttendanceStatus; Option)
        {
            Caption = 'Attendance Status';
            OptionMembers = Registered,Confirmed,Attended,NoShow,Cancelled;
            OptionCaption = 'Registered,Confirmed,Attended,No Show,Cancelled';
            ToolTip = 'Specifies the attendance status of the fighter for this camp.';
        }
        field(31; CompletionNotes; Text[250])
        {
            Caption = 'Completion Notes';
            ToolTip = 'Specifies notes on the fighter s participation and completion of the camp.';
        }
    }

    keys
    {
        key(PK; RegistrationNo.)
        {
            Clustered = true;
        }
        key(CampKey; CampNo., FighterNo.)
        {
        }
        key(FighterKey; FighterNo., RegistrationDate)
        {
        }
        key(StatusKey; AttendanceStatus)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; RegistrationNo., CampNo., FighterNo., FighterName, AttendanceStatus)
        {
        }
    }

    trigger OnInsert()
    begin
        if RegistrationNo. = '' then
            RegistrationNo. := NoSeriesMgt.GetNextNo('TCAMPREG', WorkDate(), true);
        if RegistrationDate = 0D then
            RegistrationDate := WorkDate();
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
