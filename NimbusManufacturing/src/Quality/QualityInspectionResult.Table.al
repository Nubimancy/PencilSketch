namespace Nimbus.Manufacturing.Quality;

table 83010 QualityInspectionResult
{
    Caption = 'Quality Inspection Result';
    DataClassification = CustomerContent;
    LookupPageId = QualityInspectionList;
    DrillDownPageId = QualityInspectionList;

    fields
    {
        field(1; InspectionNo; Code[20])
        {
            Caption = 'Inspection No.';
            DataClassification = CustomerContent;
        }
        field(2; ProductionOrderNo; Code[20])
        {
            Caption = 'Production Order No.';
            TableRelation = "Production Order";
            DataClassification = CustomerContent;
        }
        field(3; ItemNo; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            DataClassification = CustomerContent;
        }
        field(4; InspectionDateTime; DateTime)
        {
            Caption = 'Inspection Date Time';
            DataClassification = CustomerContent;
        }
        field(10; InspectorResourceNo; Code[20])
        {
            Caption = 'Inspector Resource No.';
            TableRelation = Resource;
            DataClassification = CustomerContent;
        }
        field(11; InspectorName; Text[100])
        {
            Caption = 'Inspector Name';
            DataClassification = CustomerContent;
        }
        field(20; MagicalPotencyMeasured; Decimal)
        {
            Caption = 'Magical Potency Measured';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(21; TargetPotency; Decimal)
        {
            Caption = 'Target Potency';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(22; PotencyVariance; Decimal)
        {
            Caption = 'Potency Variance';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(30; StabilityRating; Integer)
        {
            Caption = 'Stability Rating';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(31; ResonanceQuality; Integer)
        {
            Caption = 'Resonance Quality';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(32; AuraIntegrity; Integer)
        {
            Caption = 'Aura Integrity';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(40; OverallQualityGrade; Option)
        {
            Caption = 'Overall Quality Grade';
            OptionMembers = Failed,Poor,Fair,Good,Excellent,Masterwork;
            OptionCaption = 'Failed,Poor,Fair,Good,Excellent,Masterwork';
            DataClassification = CustomerContent;
        }
        field(41; PassedInspection; Boolean)
        {
            Caption = 'Passed Inspection';
            DataClassification = CustomerContent;
        }
        field(50; DefectsFound; Text[250])
        {
            Caption = 'Defects Found';
            DataClassification = CustomerContent;
        }
        field(51; RecommendedActions; Text[250])
        {
            Caption = 'Recommended Actions';
            DataClassification = CustomerContent;
        }
        field(52; Notes; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }
        field(60; ReworkRequired; Boolean)
        {
            Caption = 'Rework Required';
            DataClassification = CustomerContent;
        }
        field(61; ScrapRecommended; Boolean)
        {
            Caption = 'Scrap Recommended';
            DataClassification = CustomerContent;
        }
        field(100; LastModifiedDateTime; DateTime)
        {
            Caption = 'Last Modified Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; InspectionNo)
        {
            Clustered = true;
        }
        key(ProdOrder; ProductionOrderNo)
        {
        }
        key(Item; ItemNo)
        {
        }
    }

    trigger OnInsert()
    begin
        LastModifiedDateTime := CurrentDateTime;
        UpdatePotencyVariance();
    end;

    trigger OnModify()
    begin
        LastModifiedDateTime := CurrentDateTime;
        UpdatePotencyVariance();
    end;

    local procedure UpdatePotencyVariance()
    begin
        if TargetPotency <> 0 then
            PotencyVariance := MagicalPotencyMeasured - TargetPotency
        else
            PotencyVariance := 0;
    end;
}
