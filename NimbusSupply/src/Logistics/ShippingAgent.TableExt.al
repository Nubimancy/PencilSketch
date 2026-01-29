tableextension 81010 "Shipping Agent" extends "Shipping Agent"
{
    fields
    {
        field(81000; "Transport Mode"; Enum "Transport Mode")
        {
            Caption = 'Transport Mode';
            ToolTip = 'Specifies the primary mode of transportation used by this shipping agent.';
            DataClassification = CustomerContent;
        }
        field(81001; "Max Difficulty Level"; Enum "Route Difficulty Level")
        {
            Caption = 'Max Difficulty Level';
            ToolTip = 'Specifies the highest route difficulty level that this shipping agent can handle.';
            DataClassification = CustomerContent;
        }
        field(81002; "Portal Capable"; Boolean)
        {
            Caption = 'Portal Capable';
            ToolTip = 'Specifies whether this shipping agent has the capability to use portal transportation.';
            DataClassification = CustomerContent;
        }
    }
}
