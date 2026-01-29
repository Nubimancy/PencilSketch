namespace Nubimancy.MysticalRoute.Route;

using Microsoft.Inventory.Location;
using Nubimancy.CoreFoundation.Geographic;

/// <summary>
/// Extends the Location table with realm metadata, geographic challenge type, and portal accessibility.
/// </summary>
tableextension 50000 "Location Ext" extends Location
{
    fields
    {
        field(50000; "Realm Code"; Code[20])
        {
            Caption = 'Realm Code';
            ToolTip = 'Specifies the realm (kingdom) this location belongs to.';
            DataClassification = CustomerContent;
        }
        field(50001; "Realm Name"; Text[100])
        {
            Caption = 'Realm Name';
            ToolTip = 'Specifies the name of the realm this location belongs to.';
            DataClassification = CustomerContent;
        }
        field(50002; "Geographic Challenge Type"; Enum "Geographic Challenge Type")
        {
            Caption = 'Geographic Challenge Type';
            ToolTip = 'Specifies the geographic challenge type affecting access to this location.';
            DataClassification = CustomerContent;
        }
        field(50003; "Portal Accessible"; Boolean)
        {
            Caption = 'Portal Accessible';
            ToolTip = 'Specifies whether this location is accessible via portal transport.';
            DataClassification = CustomerContent;
        }
        field(50004; "Portal Gateway Code"; Code[20])
        {
            Caption = 'Portal Gateway Code';
            ToolTip = 'Specifies the portal gateway code servicing this location.';
            DataClassification = CustomerContent;
        }
        field(50005; "Elevation (m)"; Decimal)
        {
            Caption = 'Elevation (m)';
            ToolTip = 'Specifies the elevation of this location in meters above sea level.';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 0;
        }
        field(50006; "Has Magical Barriers"; Boolean)
        {
            Caption = 'Has Magical Barriers';
            ToolTip = 'Specifies whether this location has magical barriers affecting access.';
            DataClassification = CustomerContent;
        }
        field(50007; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city associated with this location.';
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
    }
}
