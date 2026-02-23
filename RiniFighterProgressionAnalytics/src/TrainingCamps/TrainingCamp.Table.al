namespace Nubimancy.FighterProgression.TrainingCamps;

using Nubimancy.FighterProgression.SkillTranslation;

table 54015 TrainingCamp
{
    Caption = 'Training Camp';
    DataClassification = CustomerContent;
    DrillDownPageId = "Training Camp Card";
    LookupPageId = "Training Camp Card";

    fields
    {
        field(1; CampNo.; Code[20])
        {
            Caption = 'Camp No.';
            ToolTip = 'Specifies the unique identifier for this training camp.';
        }
        field(2; CampName; Text[100])
        {
            Caption = 'Camp Name';
            ToolTip = 'Specifies the name of the training camp.';
        }
        field(3; ArenaCode; Code[20])
        {
            Caption = 'Arena Code';
            ToolTip = 'Specifies the arena environment for which this camp is designed (e.g., Volcanic, Sea, Desert).';
        }
        field(4; ArenaName; Text[100])
        {
            Caption = 'Arena Name';
            ToolTip = 'Specifies the name of the arena environment.';
            Editable = false;
        }
        field(5; ArenaCompatibility; Enum ArenaCompatibility)
        {
            Caption = 'Arena Compatibility';
            ToolTip = 'Specifies the arena type this camp focuses on.';
        }
        field(10; StartDate; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the start date of the training camp.';
        }
        field(11; EndDate; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the end date of the training camp.';
        }
        field(12; DurationDays; Integer)
        {
            Caption = 'Duration Days';
            ToolTip = 'Specifies the duration of the camp in days.';
            Editable = false;
        }
        field(20; Capacity; Integer)
        {
            Caption = 'Capacity';
            ToolTip = 'Specifies the maximum number of fighters that can register for this camp.';
            MinValue = 1;
        }
        field(21; RegisteredCount; Integer)
        {
            Caption = 'Registered Count';
            ToolTip = 'Specifies the current number of registered fighters.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("Training Camp Registration" where(CampNo. = field(CampNo.)));
        }
        field(22; PricePerFighter; Decimal)
        {
            Caption = 'Price Per Fighter';
            DecimalPlaces = 2;
            MinValue = 0;
            ToolTip = 'Specifies the registration fee per fighter.';
        }
        field(23; CurrencyCode; Code[10])
        {
            Caption = 'Currency Code';
            ToolTip = 'Specifies the currency used for the camp fee.';
            TableRelation = Currency.Code;
        }
        field(30; LeadCoachName; Text[100])
        {
            Caption = 'Lead Coach';
            ToolTip = 'Specifies the name of the lead coach for this camp.';
        }
        field(31; LeadCoachResourceNo.; Code[20])
        {
            Caption = 'Lead Coach Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the lead coach.';
        }
        field(40; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the training camp program.';
        }
        field(50; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Open,Confirmed,Cancelled,Completed;
            OptionCaption = 'Open,Confirmed,Cancelled,Completed';
            ToolTip = 'Specifies the current status of this training camp.';
        }
    }

    keys
    {
        key(PK; CampNo.)
        {
            Clustered = true;
        }
        key(ArenaKey; ArenaCode, StartDate)
        {
        }
        key(StatusKey; Status, StartDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; CampNo., CampName, ArenaCode, StartDate, Status)
        {
        }
    }

    trigger OnInsert()
    begin
        if CampNo. = '' then
            CampNo. := NoSeriesMgt.GetNextNo('TCAMP', WorkDate(), true);
    end;

    trigger OnModify()
    begin
        CalcDuration();
    end;

    local procedure CalcDuration()
    begin
        if (StartDate <> 0D) and (EndDate <> 0D) and (EndDate >= StartDate) then
            DurationDays := EndDate - StartDate + 1
        else
            DurationDays := 0;
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
