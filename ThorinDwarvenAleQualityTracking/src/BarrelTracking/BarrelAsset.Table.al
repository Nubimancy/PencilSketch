namespace Nubimancy.AleQuality.BarrelTracking;

using Nubimancy.AleQuality.Preservation;

table 62010 "Barrel Asset"
{
    Caption = 'Barrel Asset';
    DataClassification = CustomerContent;
    DrillDownPageId = "Barrel List";
    LookupPageId = "Barrel List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the unique identifier for the enchanted barrel.';
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the enchanted barrel.';
        }
        field(10; "Fixed Asset No."; Code[20])
        {
            Caption = 'Fixed Asset No.';
            DataClassification = CustomerContent;
            TableRelation = "Fixed Asset"."No.";
            ToolTip = 'Specifies the linked fixed asset for this barrel.';
        }
        field(11; "Barrel Status"; Enum "Barrel Status")
        {
            Caption = 'Barrel Status';
            ToolTip = 'Specifies the current operational status of the barrel.';
        }
        field(20; "Enchantment Date"; Date)
        {
            Caption = 'Enchantment Date';
            ToolTip = 'Specifies the date the barrel was last enchanted.';
        }
        field(21; "Enchantment Type"; Text[50])
        {
            Caption = 'Enchantment Type';
            ToolTip = 'Specifies the type of preservation enchantment applied to the barrel.';
        }
        field(22; "Expected Lifespan (Days)"; Integer)
        {
            Caption = 'Expected Lifespan (Days)';
            ToolTip = 'Specifies the expected number of days the enchantment remains effective.';
            MinValue = 0;
        }
        field(23; "Re-enchantment Count"; Integer)
        {
            Caption = 'Re-enchantment Count';
            ToolTip = 'Specifies how many times this barrel has been re-enchanted.';
            MinValue = 0;
            Editable = false;
        }
        field(30; "Current Location Code"; Code[10])
        {
            Caption = 'Current Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the current location of the barrel (hub, tavern, in transit, at Delyra).';
        }
        field(31; "Current Preservation %"; Decimal)
        {
            Caption = 'Current Preservation %';
            ToolTip = 'Specifies the current preservation effectiveness percentage.';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 1;
        }
        field(32; "Current Preservation Level"; Enum "Preservation Level")
        {
            Caption = 'Current Preservation Level';
            ToolTip = 'Specifies the current preservation level category based on effectiveness percentage.';
        }
        field(40; "Last Measurement Date"; Date)
        {
            Caption = 'Last Measurement Date';
            ToolTip = 'Specifies the date of the last preservation measurement.';
        }
        field(41; "Next Re-enchantment Date"; Date)
        {
            Caption = 'Next Re-enchantment Date';
            ToolTip = 'Specifies the scheduled date for the next re-enchantment.';
        }
        field(50; "Retirement Date"; Date)
        {
            Caption = 'Retirement Date';
            ToolTip = 'Specifies the date the barrel was retired from service.';
        }
        field(51; "Retirement Reason"; Text[250])
        {
            Caption = 'Retirement Reason';
            ToolTip = 'Specifies the reason the barrel was retired.';
        }
        field(60; "Total Trips"; Integer)
        {
            Caption = 'Total Trips';
            ToolTip = 'Specifies the total number of delivery trips this barrel has completed.';
            MinValue = 0;
            Editable = false;
        }
        field(61; "Commissioned Date"; Date)
        {
            Caption = 'Commissioned Date';
            ToolTip = 'Specifies the date the barrel was first put into service.';
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(StatusKey; "Barrel Status")
        {
        }
        key(LocationKey; "Current Location Code")
        {
        }
        key(ReenchantmentKey; "Next Re-enchantment Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Description, "Barrel Status")
        {
        }
        fieldgroup(Brick; "No.", Description, "Barrel Status", "Current Preservation %")
        {
        }
    }
}
