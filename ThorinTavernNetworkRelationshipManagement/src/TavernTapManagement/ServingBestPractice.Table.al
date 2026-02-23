namespace Nubimancy.TavernNetwork.TavernTapManagement;

table 63012 ServingBestPractice
{
    Caption = 'Serving Best Practice';
    DataClassification = CustomerContent;
    DrillDownPageId = ServingBestPracticeList;
    LookupPageId = ServingBestPracticeList;

    fields
    {
        field(1; AleTypeCode; Code[20])
        {
            Caption = 'Ale Type Code';
            NotBlank = true;
            TableRelation = Item."No.";
            ToolTip = 'Specifies the ale item these serving best practices apply to.';
        }
        field(10; RecommendedServingTemp; Decimal)
        {
            Caption = 'Recommended Serving Temp. (°C)';
            DecimalPlaces = 1;
            ToolTip = 'Specifies the ideal serving temperature in degrees Celsius for this ale type.';
        }
        field(11; TempToleranceDegrees; Decimal)
        {
            Caption = 'Temp. Tolerance (°C)';
            DecimalPlaces = 1;
            MinValue = 0;
            InitValue = 1;
            ToolTip = 'Specifies the acceptable temperature variance in degrees Celsius above or below the recommended serving temperature.';
        }
        field(12; PourTechnique; Text[250])
        {
            Caption = 'Pour Technique';
            ToolTip = 'Specifies the recommended pouring technique for this ale, including glass angle and pour speed.';
        }
        field(13; GlasswareType; Text[100])
        {
            Caption = 'Glassware Type';
            ToolTip = 'Specifies the recommended glassware style that best showcases this ale.';
        }
        field(14; TastingNotes; Text[500])
        {
            Caption = 'Tasting Notes';
            ToolTip = 'Specifies the flavour profile and tasting notes for this ale, intended for tavern staff education.';
        }
        field(20; LastReviewedDate; Date)
        {
            Caption = 'Last Reviewed Date';
            ToolTip = 'Specifies the date these serving guidelines were last reviewed and updated.';
        }
        field(21; ReviewedBy; Code[50])
        {
            Caption = 'Reviewed By';
            TableRelation = User."User Name";
            ToolTip = 'Specifies who last reviewed and approved these serving best practices.';
        }
        field(22; FoodPairingNotes; Text[250])
        {
            Caption = 'Food Pairing Notes';
            ToolTip = 'Specifies recommended food pairings for this ale to support tavern staff recommendations.';
        }
        field(23; StorageGuidelines; Text[250])
        {
            Caption = 'Storage Guidelines';
            ToolTip = 'Specifies storage conditions and shelf life guidance for this ale once tapped.';
        }
    }

    keys
    {
        key(PK; AleTypeCode)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; AleTypeCode, RecommendedServingTemp, GlasswareType, LastReviewedDate)
        {
        }
    }
}
