namespace Nubimancy.Supply.Setup;

/// <summary>
/// Configuration table for Nimbus Supply module settings.
/// </summary>
table 81000 SupplySetup
{
    Caption = 'Supply Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; PrimaryKey; Code[10])
        {
            Caption = 'Primary Key';
            ToolTip = 'Specifies the primary key for the setup record.';
            DataClassification = CustomerContent;
        }
        field(10; DefaultRouteDifficulty; Code[20])
        {
            Caption = 'Default Route Difficulty';
            ToolTip = 'Specifies the default route difficulty code to use for new routes.';
            DataClassification = CustomerContent;
            TableRelation = RouteDifficulty;
        }
        field(11; EnableRoutePlanning; Boolean)
        {
            Caption = 'Enable Route Planning';
            ToolTip = 'Specifies whether route planning features are enabled.';
            DataClassification = CustomerContent;
        }
        field(12; EnableLogisticsTracking; Boolean)
        {
            Caption = 'Enable Logistics Tracking';
            ToolTip = 'Specifies whether logistics tracking features are enabled.';
            DataClassification = CustomerContent;
        }
        field(20; DefaultTransportMode; Enum TransportMode)
        {
            Caption = 'Default Transport Mode';
            ToolTip = 'Specifies the default transport mode for new shipments.';
            DataClassification = CustomerContent;
        }
        field(21; Auto-CalculateRouteCosts; Boolean)
        {
            Caption = 'Auto-Calculate Route Costs';
            ToolTip = 'Specifies whether to automatically calculate route costs based on difficulty levels.';
            DataClassification = CustomerContent;
        }
        field(30; GreenDifficultyCostMultiplier; Decimal)
        {
            Caption = 'Green Difficulty Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier for routes with Green difficulty level.';
            DataClassification = CustomerContent;
            InitValue = 1.0;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(31; YellowDifficultyCostMultiplier; Decimal)
        {
            Caption = 'Yellow Difficulty Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier for routes with Yellow difficulty level.';
            DataClassification = CustomerContent;
            InitValue = 1.3;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(32; OrangeDifficultyCostMultiplier; Decimal)
        {
            Caption = 'Orange Difficulty Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier for routes with Orange difficulty level.';
            DataClassification = CustomerContent;
            InitValue = 1.6;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(33; RedDifficultyCostMultiplier; Decimal)
        {
            Caption = 'Red Difficulty Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier for routes with Red difficulty level.';
            DataClassification = CustomerContent;
            InitValue = 2.0;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(40; EasyDifficultyCostMultiplier; Decimal)
        {
            Caption = 'Easy Difficulty Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier for shipments with Easy difficulty level.';
            DataClassification = CustomerContent;
            InitValue = 1.0;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(41; ModerateDifficultyCostMultiplier; Decimal)
        {
            Caption = 'Moderate Difficulty Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier for shipments with Moderate difficulty level.';
            DataClassification = CustomerContent;
            InitValue = 1.25;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(42; DifficultCostMultiplier; Decimal)
        {
            Caption = 'Difficult Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier for shipments with Difficult difficulty level.';
            DataClassification = CustomerContent;
            InitValue = 1.5;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(43; HazardousCostMultiplier; Decimal)
        {
            Caption = 'Hazardous Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier for shipments with Hazardous difficulty level.';
            DataClassification = CustomerContent;
            InitValue = 2.0;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(44; ExtremeCostMultiplier; Decimal)
        {
            Caption = 'Extreme Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier for shipments with Extreme difficulty level.';
            DataClassification = CustomerContent;
            InitValue = 2.5;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeInsertSupplySetup(Rec, IsHandled);
        if IsHandled then
            exit;

        // Standard insert logic would be here (currently empty for this table)

        IntEvents.OnAfterInsertSupplySetup(Rec);
    end;
}
