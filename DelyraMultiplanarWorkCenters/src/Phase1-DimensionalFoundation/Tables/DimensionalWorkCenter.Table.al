namespace Nubimancy.MultiPlanar.Foundation;

table 59000 "Dimensional Work Center"
{
    Caption = 'Dimensional Work Center';
    DataClassification = CustomerContent;
    LookupPageId = "Dimensional Work Center Mgmt.";
    DrillDownPageId = "Dimensional Work Center Mgmt.";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for the dimensional work center.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; "Name"; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the name of the dimensional work center.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Description"; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the dimensional work center.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Time Acceleration Ratio"; Decimal)
        {
            Caption = 'Time Acceleration Ratio';
            ToolTip = 'Specifies the time acceleration ratio (e.g., 5.0 means 5 pocket dimension days = 1 real-world day).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 1;
            DecimalPlaces = 1 : 2;
        }
        field(11; "Dimensional Status"; Enum "Dimensional Status")
        {
            Caption = 'Dimensional Status';
            ToolTip = 'Specifies the current operational status of the dimensional work center.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Last Safety Check Date"; Date)
        {
            Caption = 'Last Safety Check Date';
            ToolTip = 'Specifies the date of the last temporal anchor safety check.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(13; "Safety Check Interval (Days)"; Integer)
        {
            Caption = 'Safety Check Interval (Days)';
            ToolTip = 'Specifies the number of days between required safety checks.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 1;
            InitValue = 30;
        }
        field(14; "Next Safety Check Date"; Date)
        {
            Caption = 'Next Safety Check Date';
            ToolTip = 'Specifies the date of the next required safety check.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; "Work Center No."; Code[20])
        {
            Caption = 'Work Center No.';
            ToolTip = 'Specifies the linked BC work center number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Work Center"."No.";
        }
        field(21; "Max Staff Hours Per Day"; Decimal)
        {
            Caption = 'Max Staff Hours Per Day';
            ToolTip = 'Specifies the maximum real-world hours staff may work per day in accelerated time.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
            InitValue = 8;
            DecimalPlaces = 1 : 2;
        }
        field(30; "Location Code"; Code[20])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the physical location associated with this dimensional work center.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; "Active Production Orders"; Integer)
        {
            Caption = 'Active Production Orders';
            ToolTip = 'Specifies the count of active production orders in this work center.';
            ApplicationArea = All;
            FieldClass = FlowField;
            CalcFormula = count("Temporal Schedule" where("Dimensional Work Center" = field(Code), "Is Completed" = const(false)));
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(Status; "Dimensional Status")
        {
        }
    }

    trigger OnInsert()
    begin
        if "Safety Check Interval (Days)" = 0 then
            "Safety Check Interval (Days)" := 30;
    end;
}
