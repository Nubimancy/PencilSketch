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
