namespace Nubimancy.MultiHabitat.Habitat;

table 58001 "Habitat Condition Log"
{
    Caption = 'Habitat Condition Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this condition log record.';
        }
        field(2; "Habitat Code"; Code[20])
        {
            Caption = 'Habitat Code';
            TableRelation = "Habitat Profile".Code;
            ToolTip = 'Specifies the habitat being monitored.';
        }
        field(10; "Log Date"; Date)
        {
            Caption = 'Log Date';
            ToolTip = 'Specifies the date of the environmental reading.';
        }
        field(11; "Log Time"; Time)
        {
            Caption = 'Log Time';
            ToolTip = 'Specifies the time of the environmental reading.';
        }
        field(20; "Actual Temperature (C)"; Decimal)
        {
            Caption = 'Actual Temperature (C)';
            DecimalPlaces = 1;
            ToolTip = 'Specifies the measured temperature in Celsius.';
        }
        field(21; "Actual Humidity (%)"; Decimal)
        {
            Caption = 'Actual Humidity (%)';
            DecimalPlaces = 1;
            ToolTip = 'Specifies the measured humidity percentage.';
        }
        field(22; "Actual Lighting"; Text[50])
        {
            Caption = 'Actual Lighting';
            ToolTip = 'Specifies the measured lighting conditions.';
        }
        field(30; "Temperature Deviation"; Boolean)
        {
            Caption = 'Temperature Deviation';
            Editable = false;
            ToolTip = 'Specifies whether the temperature is outside the required range.';
        }
        field(31; "Humidity Deviation"; Boolean)
        {
            Caption = 'Humidity Deviation';
            Editable = false;
            ToolTip = 'Specifies whether the humidity is outside the required range.';
        }
        field(40; "Alert Created"; Boolean)
        {
            Caption = 'Alert Created';
            ToolTip = 'Specifies whether an environmental deviation alert was generated.';
        }
        field(41; "Alert Description"; Text[250])
        {
            Caption = 'Alert Description';
            ToolTip = 'Specifies details of the environmental deviation alert.';
        }
        field(50; "Recorded By"; Code[50])
        {
            Caption = 'Recorded By';
            ToolTip = 'Specifies the user who recorded this condition log entry.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(HabitatDateKey; "Habitat Code", "Log Date", "Log Time")
        {
        }
    }

    trigger OnInsert()
    begin
        CheckDeviations();
    end;

    /// Checks actual conditions against habitat profile requirements and flags deviations.
    local procedure CheckDeviations()
    var
        HabitatProfile: Record "Habitat Profile";
    begin
        if not HabitatProfile.Get("Habitat Code") then
            exit;

        "Temperature Deviation" :=
            ("Actual Temperature (C)" < HabitatProfile."Min. Temperature (C)") or
            ("Actual Temperature (C)" > HabitatProfile."Max. Temperature (C)");

        "Humidity Deviation" :=
            ("Actual Humidity (%)" < HabitatProfile."Min. Humidity (%)") or
            ("Actual Humidity (%)" > HabitatProfile."Max. Humidity (%)");

        if "Temperature Deviation" or "Humidity Deviation" then begin
            "Alert Created" := true;
            "Alert Description" := BuildAlertDescription(HabitatProfile);
        end;
    end;

    local procedure BuildAlertDescription(HabitatProfile: Record "Habitat Profile"): Text[250]
    var
        AlertText: Text;
    begin
        AlertText := HabitatProfile.Name + ' environmental deviation:';
        if "Temperature Deviation" then
            AlertText += ' Temperature ' + Format("Actual Temperature (C)") + 'C outside range ' +
                Format(HabitatProfile."Min. Temperature (C)") + '-' + Format(HabitatProfile."Max. Temperature (C)") + 'C.';
        if "Humidity Deviation" then
            AlertText += ' Humidity ' + Format("Actual Humidity (%)") + '% outside range ' +
                Format(HabitatProfile."Min. Humidity (%)") + '-' + Format(HabitatProfile."Max. Humidity (%)") + '%.';
        exit(CopyStr(AlertText, 1, 250));
    end;
}
