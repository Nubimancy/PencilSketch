namespace Nubimancy.MultiPlanar.Quality;

using Nubimancy.MultiPlanar.Foundation;

table 59005 "Dimensional Quality Test"
{
    Caption = 'Dimensional Quality Test';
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
        field(2; "Production Order No."; Code[20])
        {
            Caption = 'Production Order No.';
            ToolTip = 'Specifies the related production order.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item being tested.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
        field(4; "Dimensional Work Center"; Code[20])
        {
            Caption = 'Dimensional Work Center';
            ToolTip = 'Specifies the work center where the item was produced.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Dimensional Work Center".Code;
        }
        field(10; "Test Date"; Date)
        {
            Caption = 'Test Date';
            ToolTip = 'Specifies the date of the quality test.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Test Type"; Option)
        {
            Caption = 'Test Type';
            ToolTip = 'Specifies the type of quality test performed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = ' ',"Dimension Function","Real World Function","Temporal Aging","Cross-Dimensional";
            OptionCaption = ' ,Dimension Function,Real World Function,Temporal Aging,Cross-Dimensional';
        }
        field(12; "Test Result"; Enum "Temporal Test Result")
        {
            Caption = 'Test Result';
            ToolTip = 'Specifies the result of the quality test.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; "Aging Simulation Days"; Integer)
        {
            Caption = 'Aging Simulation Days';
            ToolTip = 'Specifies the number of real-world days simulated in the temporal aging test.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "Quality Drift Percentage"; Decimal)
        {
            Caption = 'Quality Drift Percentage';
            ToolTip = 'Specifies the percentage of quality drift detected (e.g., 5% = enchantment power reduced by 5%).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 1 : 2;
        }
        field(22; "Passed"; Boolean)
        {
            Caption = 'Passed';
            ToolTip = 'Specifies whether the quality test passed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; "Tested By"; Code[50])
        {
            Caption = 'Tested By';
            ToolTip = 'Specifies who performed the test.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; "Notes"; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies notes about the quality test.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(32; "Certification Stamp"; Code[50])
        {
            Caption = 'Certification Stamp';
            ToolTip = 'Specifies the dimensional certification stamp generated from testing.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(33; "Quality Grade"; Option)
        {
            Caption = 'Quality Grade';
            ToolTip = 'Specifies the quality grade assigned based on test results.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = ' ',Premium,Standard,Economy,Rejected;
            OptionCaption = ' ,Premium,Standard,Economy,Rejected';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ProdOrder; "Production Order No.", "Test Type")
        {
        }
        key(Item; "Item No.", "Test Date")
        {
        }
    }
}
