namespace Nubimancy.Manufacturing.Production;

tableextension 83001 "Location" extends Location
{
    fields
    {
        field(83000; "Retail Profile"; Text[50])
        {
            Caption = 'Retail Profile';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the retail profile for this location, defining retail-specific characteristics and operations.';
        }
        field(83001; "Demand Pattern Data"; Text[250])
        {
            Caption = 'Demand Pattern Data';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies demand pattern information for this location, used in production planning and forecasting.';
        }
        field(83002; "Workshop Type"; Text[50])
        {
            Caption = 'Workshop Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the type of workshop at this location, defining manufacturing capabilities and specializations.';
        }
    }
}
