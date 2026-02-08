tableextension 81010 ShippingAgent extends "Shipping Agent"
{
    fields
    {
        field(81000; NIMTransportMode; Enum "Transport Mode")
        {
            Caption = 'Transport Mode';
            ToolTip = 'Specifies the primary mode of transportation used by this shipping agent.';
            DataClassification = CustomerContent;
        }
        field(81001; NIMMaxDifficultyLevel; Enum "Route Difficulty Level")
        {
            Caption = 'Max Difficulty Level';
            ToolTip = 'Specifies the highest route difficulty level that this shipping agent can handle.';
            DataClassification = CustomerContent;
        }
        field(81002; NIMPortalCapable; Boolean)
        {
            Caption = 'Portal Capable';
            ToolTip = 'Specifies whether this shipping agent has the capability to use portal transportation.';
            DataClassification = CustomerContent;
        }
    }
}
