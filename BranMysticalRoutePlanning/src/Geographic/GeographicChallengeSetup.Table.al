namespace Nubimancy.MysticalRoute.Geographic;

using Nubimancy.CoreFoundation.Geographic;
using Nubimancy.Supply.Setup;

/// <summary>
/// Configures difficulty ratings and modifiers per route segment type.
/// Scores route challenges by elevation, climate, magical barriers, and other factors.
/// </summary>
table 50000 "Geographic Challenge Setup"
{
    Caption = 'Geographic Challenge Setup';
    DataClassification = CustomerContent;
    LookupPageId = "Geographic Challenge Setup";
    DrillDownPageId = "Geographic Challenge Setup";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this geographic challenge setup.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(10; "Challenge Type"; Enum "Geographic Challenge Type")
        {
            Caption = 'Challenge Type';
            ToolTip = 'Specifies the type of geographic challenge (Floating, Underground, Volcanic, etc.).';
            DataClassification = CustomerContent;
        }
        field(11; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this geographic challenge configuration.';
            DataClassification = CustomerContent;
        }
        field(20; "Base Difficulty Points"; Integer)
        {
            Caption = 'Base Difficulty Points';
            ToolTip = 'Specifies the base difficulty points added by this challenge type.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(21; "Elevation Modifier"; Decimal)
        {
            Caption = 'Elevation Modifier';
            ToolTip = 'Specifies the additional difficulty modifier for elevation changes.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(22; "Climate Modifier"; Decimal)
        {
            Caption = 'Climate Modifier';
            ToolTip = 'Specifies the additional difficulty modifier for climate conditions.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(23; "Magical Barrier Modifier"; Decimal)
        {
            Caption = 'Magical Barrier Modifier';
            ToolTip = 'Specifies the additional difficulty modifier for magical barriers.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(30; "Resulting Difficulty Level"; Enum RouteDifficultyLevel)
        {
            Caption = 'Resulting Difficulty Level';
            ToolTip = 'Specifies the difficulty level that results from this challenge combination.';
            DataClassification = CustomerContent;
        }
        field(40; "Cost Multiplier"; Decimal)
        {
            Caption = 'Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier applied to routes with this challenge.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            InitValue = 1;
        }
        field(41; "Transit Time Factor"; Decimal)
        {
            Caption = 'Transit Time Factor';
            ToolTip = 'Specifies the factor applied to transit time for routes with this challenge.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            InitValue = 1;
        }
        field(50; "Min Score Threshold"; Integer)
        {
            Caption = 'Min Score Threshold';
            ToolTip = 'Specifies the minimum cumulative score at which this difficulty level applies.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(51; "Max Score Threshold"; Integer)
        {
            Caption = 'Max Score Threshold';
            ToolTip = 'Specifies the maximum cumulative score at which this difficulty level applies.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(60; "Required Capability"; Text[100])
        {
            Caption = 'Required Capability';
            ToolTip = 'Specifies shipping agent capabilities required to traverse this challenge.';
            DataClassification = CustomerContent;
        }
        field(70; "Seasonal Variation"; Boolean)
        {
            Caption = 'Seasonal Variation';
            ToolTip = 'Specifies whether this challenge difficulty varies by season.';
            DataClassification = CustomerContent;
        }
        field(71; "Winter Modifier"; Decimal)
        {
            Caption = 'Winter Modifier';
            ToolTip = 'Specifies additional difficulty modifier during winter months.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(72; "Summer Modifier"; Decimal)
        {
            Caption = 'Summer Modifier';
            ToolTip = 'Specifies additional difficulty modifier during summer months.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ChallengeKey; "Challenge Type")
        {
        }
        key(DifficultyKey; "Resulting Difficulty Level")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Challenge Type", Description, "Base Difficulty Points")
        {
        }
    }
}
