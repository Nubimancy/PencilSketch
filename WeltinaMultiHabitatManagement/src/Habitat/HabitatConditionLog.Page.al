namespace Nubimancy.MultiHabitat.Habitat;

page 58003 "Habitat Condition Log"
{
    ApplicationArea = All;
    Caption = 'Habitat Condition Log';
    PageType = List;
    AboutTitle = 'About Habitat Conditions';
    AboutText = 'Monitor environmental condition readings for habitats including temperature and humidity measurements, deviation alerts, and alert descriptions. Ensures habitats maintain appropriate environmental parameters for resident creatures.';
    SourceTable = "Habitat Condition Log";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Habitat Code"; Rec."Habitat Code")
                {
                    ApplicationArea = All;
                }
                field("Log Date"; Rec."Log Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the reading.';
                }
                field("Log Time"; Rec."Log Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time of the reading.';
                }
                field("Actual Temperature (C)"; Rec."Actual Temperature (C)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the measured temperature.';
                }
                field("Actual Humidity (%)"; Rec."Actual Humidity (%)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the measured humidity.';
                }
                field("Temperature Deviation"; Rec."Temperature Deviation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether temperature is outside range.';
                }
                field("Humidity Deviation"; Rec."Humidity Deviation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether humidity is outside range.';
                }
                field("Alert Created"; Rec."Alert Created")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether an alert was generated.';
                }
                field("Alert Description"; Rec."Alert Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the alert details.';
                }
            }
        }
    }
}
