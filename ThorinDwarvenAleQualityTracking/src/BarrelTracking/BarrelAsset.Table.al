namespace Nubimancy.AleQuality.BarrelTracking;

using Nubimancy.AleQuality.Preservation;

table 62010 BarrelAsset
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
        field(10; FixedAssetNo.; Code[20])
        {
            Caption = 'Fixed Asset No.';
            DataClassification = CustomerContent;
            TableRelation = "Fixed Asset"."No.";
            ToolTip = 'Specifies the linked fixed asset for this barrel.';
        }
        field(11; BarrelStatus; Enum "Barrel Status")
        {
            Caption = 'Barrel Status';
            ToolTip = 'Specifies the current operational status of the barrel.';
        }
        field(20; EnchantmentDate; Date)
        {
            Caption = 'Enchantment Date';
            ToolTip = 'Specifies the date the barrel was last enchanted.';
        }
        field(21; EnchantmentType; Text[50])
        {
            Caption = 'Enchantment Type';
            ToolTip = 'Specifies the type of preservation enchantment applied to the barrel.';
        }
        field(22; ExpectedLifespan(Days); Integer)
        {
            Caption = 'Expected Lifespan (Days)';
            ToolTip = 'Specifies the expected number of days the enchantment remains effective.';
            MinValue = 0;
        }
        field(23; Re-enchantmentCount; Integer)
        {
            Caption = 'Re-enchantment Count';
            ToolTip = 'Specifies how many times this barrel has been re-enchanted.';
            MinValue = 0;
            Editable = false;
        }
        field(30; CurrentLocationCode; Code[10])
        {
            Caption = 'Current Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the current location of the barrel (hub, tavern, in transit, at Delyra).';
        }
        field(31; CurrentPreservation%; Decimal)
        {
            Caption = 'Current Preservation %';
            ToolTip = 'Specifies the current preservation effectiveness percentage.';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 1;
        }
        field(32; CurrentPreservationLevel; Enum "Preservation Level")
        {
            Caption = 'Current Preservation Level';
            ToolTip = 'Specifies the current preservation level category based on effectiveness percentage.';
        }
        field(40; LastMeasurementDate; Date)
        {
            Caption = 'Last Measurement Date';
            ToolTip = 'Specifies the date of the last preservation measurement.';
        }
        field(41; NextRe-enchantmentDate; Date)
        {
            Caption = 'Next Re-enchantment Date';
            ToolTip = 'Specifies the scheduled date for the next re-enchantment.';
        }
        field(50; RetirementDate; Date)
        {
            Caption = 'Retirement Date';
            ToolTip = 'Specifies the date the barrel was retired from service.';
        }
        field(51; RetirementReason; Text[250])
        {
            Caption = 'Retirement Reason';
            ToolTip = 'Specifies the reason the barrel was retired.';
        }
        field(60; TotalTrips; Integer)
        {
            Caption = 'Total Trips';
            ToolTip = 'Specifies the total number of delivery trips this barrel has completed.';
            MinValue = 0;
            Editable = false;
        }
        field(61; CommissionedDate; Date)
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
