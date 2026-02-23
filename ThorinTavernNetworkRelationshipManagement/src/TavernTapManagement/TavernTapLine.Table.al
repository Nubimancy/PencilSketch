namespace Nubimancy.TavernNetwork.TavernTapManagement;

table 63011 TavernTapLine
{
    Caption = 'Tavern Tap Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ConfigurationNo.; Code[20])
        {
            Caption = 'Configuration No.';
            TableRelation = TavernTapConfiguration.ConfigurationNo.;
            ToolTip = 'Specifies the parent tap configuration record.';
        }
        field(2; TapNo.; Integer)
        {
            Caption = 'Tap No.';
            MinValue = 1;
            ToolTip = 'Specifies the tap number (physical tap identifier at the bar).';
        }
        field(10; AleTypeCode; Code[20])
        {
            Caption = 'Ale Type Code';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the ale item assigned to this tap.';
        }
        field(11; ServingTemperature; Decimal)
        {
            Caption = 'Serving Temperature (°C)';
            DecimalPlaces = 1;
            ToolTip = 'Specifies the optimal serving temperature in degrees Celsius for the ale on this tap.';
        }
        field(12; LastCleanedDate; Date)
        {
            Caption = 'Last Cleaned Date';
            ToolTip = 'Specifies the date this tap line was last cleaned and maintained.';

            trigger OnValidate()
            begin
                RecalcCleaningDueDate();
            end;
        }
        field(13; CleaningIntervalDays; Integer)
        {
            Caption = 'Cleaning Interval (Days)';
            MinValue = 1;
            InitValue = 14;
            ToolTip = 'Specifies how frequently (in days) this tap line should be cleaned. Default is 14 days.';

            trigger OnValidate()
            begin
                RecalcCleaningDueDate();
            end;
        }
        field(14; NextCleaningDueDate; Date)
        {
            Caption = 'Next Cleaning Due Date';
            Editable = false;
            ToolTip = 'Specifies the date by which this tap line must next be cleaned, calculated from Last Cleaned Date plus Cleaning Interval.';
        }
        field(20; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any tap-specific notes or issues for this line.';
        }
    }

    keys
    {
        key(PK; ConfigurationNo., TapNo.)
        {
            Clustered = true;
        }
        key(AleKey; AleTypeCode, ConfigurationNo.)
        {
        }
        key(CleaningDue; NextCleaningDueDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ConfigurationNo., TapNo., AleTypeCode, ServingTemperature, LastCleanedDate, NextCleaningDueDate)
        {
        }
    }

    /// <summary>
    /// Returns true when the tap line is overdue for cleaning.
    /// </summary>
    procedure IsCleaningDue(): Boolean
    begin
        if NextCleaningDueDate = 0D then
            exit(false);
        exit(NextCleaningDueDate <= Today());
    end;

    local procedure RecalcCleaningDueDate()
    begin
        if (LastCleanedDate <> 0D) and (CleaningIntervalDays > 0) then
            NextCleaningDueDate := CalcDate('<+' + Format(CleaningIntervalDays) + 'D>', LastCleanedDate)
        else
            NextCleaningDueDate := 0D;
    end;
}
