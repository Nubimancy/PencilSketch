namespace Nimbus.Supply.Extensions;

using Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Extends BC's Location table with Nimbus Supply fields
/// </summary>
tableextension 81001 LocationExt extends Location
{
    fields
    {
        field(81000; NIMCityCode; Code[20])
        {
            Caption = 'City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
        }
        field(81001; NIMPortalGatewayAccess; Boolean)
        {
            Caption = 'Portal Gateway Access';
            DataClassification = CustomerContent;
        }
        field(81002; NIMPortalAddress; Text[100])
        {
            Caption = 'Portal Address';
            DataClassification = CustomerContent;
        }
        field(81003; NIMClimateControlled; Boolean)
        {
            Caption = 'Climate Controlled';
            DataClassification = CustomerContent;
        }
        field(81004; NIMMagicalPreservation; Boolean)
        {
            Caption = 'Magical Preservation';
            DataClassification = CustomerContent;
        }
        field(81005; NIMSecurityLevel; Integer)
        {
            Caption = 'Security Level';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
    }
}
