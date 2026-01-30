namespace Nubimancy.MultiPlanar.Resources;

using Nubimancy.MultiPlanar.Foundation;

table 59004 "Material Stability Record"
{
    Caption = 'Material Stability Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the entry number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item being tracked.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
        field(3; "Dimensional Work Center"; Code[20])
        {
            Caption = 'Dimensional Work Center';
            ToolTip = 'Specifies the dimensional work center where the material was exposed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Dimensional Work Center".Code;
        }
        field(10; "Stability Rating"; Enum "Stability Rating")
        {
            Caption = 'Stability Rating';
            ToolTip = 'Specifies the current stability rating of the material in dimensional context.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Dimension Days Exposed"; Decimal)
        {
            Caption = 'Dimension Days Exposed';
            ToolTip = 'Specifies how many pocket dimension days the material was exposed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 1 : 2;
        }
        field(12; "Real World Days Equivalent"; Decimal)
        {
            Caption = 'Real World Days Equivalent';
            ToolTip = 'Specifies the real-world equivalent aging of the material.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 1 : 2;
        }
        field(13; "Aging Rate Factor"; Decimal)
        {
            Caption = 'Aging Rate Factor';
            ToolTip = 'Specifies how the material ages relative to normal time (1.0 = normal, <1.0 = slower, >1.0 = faster).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 4;
            InitValue = 1;
        }
        field(20; "Observation Date"; Date)
        {
            Caption = 'Observation Date';
            ToolTip = 'Specifies the date of this stability observation.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "Quality Impact"; Text[250])
        {
            Caption = 'Quality Impact';
            ToolTip = 'Specifies the observed quality impact on the material.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(22; "Degradation Detected"; Boolean)
        {
            Caption = 'Degradation Detected';
            ToolTip = 'Specifies whether material degradation was detected.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(23; "Substitute Item No."; Code[20])
        {
            Caption = 'Substitute Item No.';
            ToolTip = 'Specifies a recommended dimension-stable substitute item.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Item; "Item No.", "Observation Date")
        {
        }
        key(Rating; "Stability Rating")
        {
        }
    }
}
