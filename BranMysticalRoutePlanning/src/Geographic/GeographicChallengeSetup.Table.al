namespace Nubimancy.MysticalRoute.Geographic;

using Nubimancy.CoreFoundation.Geographic;
using Nubimancy.Supply.Setup;

/// <summary>
/// Configures difficulty ratings and modifiers per route segment type.
/// Scores route challenges by elevation, climate, magical barriers, and other factors.
/// </summary>
table 50000 GeographicChallengeSetup
{
    Caption = 'Geographic Challenge Setup';
    DataClassification = CustomerContent;
    LookupPageId = GeographicChallengeSetup;
    DrillDownPageId = GeographicChallengeSetup;

    fields
    {
        field(1; EntryNo; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this geographic challenge setup.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(10; ChallengeType; Enum "Geographic Challenge Type")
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
        field(20; BaseDifficultyPoints; Integer)
        {
            Caption = 'Base Difficulty Points';
            ToolTip = 'Specifies the base difficulty points added by this challenge type.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(21; ElevationModifier; Decimal)
        {
            Caption = 'Elevation Modifier';
            ToolTip = 'Specifies the additional difficulty modifier for elevation changes.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(22; ClimateModifier; Decimal)
        {
            Caption = 'Climate Modifier';
            ToolTip = 'Specifies the additional difficulty modifier for climate conditions.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(23; MagicalBarrierModifier; Decimal)
        {
            Caption = 'Magical Barrier Modifier';
            ToolTip = 'Specifies the additional difficulty modifier for magical barriers.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(30; ResultingDifficultyLevel; Enum RouteDifficultyLevel)
        {
            Caption = 'Resulting Difficulty Level';
            ToolTip = 'Specifies the difficulty level that results from this challenge combination.';
            DataClassification = CustomerContent;
        }
        field(40; CostMultiplier; Decimal)
        {
            Caption = 'Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier applied to routes with this challenge.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            InitValue = 1;
        }
        field(41; TransitTimeFactor; Decimal)
        {
            Caption = 'Transit Time Factor';
            ToolTip = 'Specifies the factor applied to transit time for routes with this challenge.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            InitValue = 1;
        }
        field(50; MinScoreThreshold; Integer)
        {
            Caption = 'Min Score Threshold';
            ToolTip = 'Specifies the minimum cumulative score at which this difficulty level applies.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(51; MaxScoreThreshold; Integer)
        {
            Caption = 'Max Score Threshold';
            ToolTip = 'Specifies the maximum cumulative score at which this difficulty level applies.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(60; RequiredCapability; Text[100])
        {
            Caption = 'Required Capability';
            ToolTip = 'Specifies shipping agent capabilities required to traverse this challenge.';
            DataClassification = CustomerContent;
        }
        field(70; SeasonalVariation; Boolean)
        {
            Caption = 'Seasonal Variation';
            ToolTip = 'Specifies whether this challenge difficulty varies by season.';
            DataClassification = CustomerContent;
        }
        field(71; WinterModifier; Decimal)
        {
            Caption = 'Winter Modifier';
            ToolTip = 'Specifies additional difficulty modifier during winter months.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(72; SummerModifier; Decimal)
        {
            Caption = 'Summer Modifier';
            ToolTip = 'Specifies additional difficulty modifier during summer months.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
    }

    keys
    {
        key(PK; EntryNo)
        {
            Clustered = true;
        }
        key(ChallengeKey; ChallengeType)
        {
        }
        key(DifficultyKey; ResultingDifficultyLevel)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ChallengeType, Description, BaseDifficultyPoints)
        {
        }
    }
}
