namespace Nubimancy.MysticalRoute.Portal;

using Nubimancy.MysticalRoute.Geographic;
using Nubimancy.CoreFoundation.Geographic;

/// <summary>
/// Available portal services with capacity, pricing, and scheduling.
/// Serves as the portal service provider registry.
/// </summary>
table 50002 PortalService
{
    Caption = 'Portal Service';
    DataClassification = CustomerContent;
    LookupPageId = PortalServiceList;
    DrillDownPageId = PortalServiceList;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for this portal service.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this portal service.';
            DataClassification = CustomerContent;
        }
        field(10; ProviderName; Text[100])
        {
            Caption = 'Provider Name';
            ToolTip = 'Specifies the name of the portal service provider.';
            DataClassification = CustomerContent;
        }
        field(11; OriginCityCode; Code[20])
        {
            Caption = 'Origin City Code';
            ToolTip = 'Specifies the origin city for this portal service.';
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
        field(12; DestinationCityCode; Code[20])
        {
            Caption = 'Destination City Code';
            ToolTip = 'Specifies the destination city for this portal service.';
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
        field(13; OriginLocationCode; Code[10])
        {
            Caption = 'Origin Location Code';
            ToolTip = 'Specifies the origin location for this portal service.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(14; DestinationLocationCode; Code[10])
        {
            Caption = 'Destination Location Code';
            ToolTip = 'Specifies the destination location for this portal service.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(20; Status; Enum "Portal Service Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this portal service.';
            DataClassification = CustomerContent;
        }
        field(30; BaseCost; Decimal)
        {
            Caption = 'Base Cost';
            ToolTip = 'Specifies the base cost for using this portal service.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(31; Costperkg; Decimal)
        {
            Caption = 'Cost per kg';
            ToolTip = 'Specifies the additional cost per kilogram of cargo.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 4;
            MinValue = 0;
        }
        field(40; MaxWeight(kg); Decimal)
        {
            Caption = 'Max Weight (kg)';
            ToolTip = 'Specifies the maximum weight capacity in kilograms.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(41; MaxVolume(cbm); Decimal)
        {
            Caption = 'Max Volume (cbm)';
            ToolTip = 'Specifies the maximum volume capacity in cubic meters.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(50; DailyCapacity; Integer)
        {
            Caption = 'Daily Capacity';
            ToolTip = 'Specifies the maximum number of reservations per day.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(51; CreatureRestrictions; Text[250])
        {
            Caption = 'Creature Restrictions';
            ToolTip = 'Specifies any creature transport restrictions for this portal.';
            DataClassification = CustomerContent;
        }
        field(60; TransitTime(Minutes); Integer)
        {
            Caption = 'Transit Time (Minutes)';
            ToolTip = 'Specifies the portal transit time in minutes (0 for instant).';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(70; DimensionalCapable; Boolean)
        {
            Caption = 'Dimensional Capable';
            ToolTip = 'Specifies whether this portal supports cross-dimensional transport.';
            DataClassification = CustomerContent;
        }
        field(80; OperatingHoursStart; Time)
        {
            Caption = 'Operating Hours Start';
            ToolTip = 'Specifies the start of operating hours for this portal service.';
            DataClassification = CustomerContent;
        }
        field(81; OperatingHoursEnd; Time)
        {
            Caption = 'Operating Hours End';
            ToolTip = 'Specifies the end of operating hours for this portal service.';
            DataClassification = CustomerContent;
        }
        field(90; MaintenanceDay; Option)
        {
            Caption = 'Maintenance Day';
            ToolTip = 'Specifies the regular maintenance day when this portal is offline.';
            DataClassification = CustomerContent;
            OptionMembers = " ",Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday;
            OptionCaption = ' ,Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday';
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(StatusKey; Status)
        {
        }
        key(RouteKey; OriginCityCode, DestinationCityCode)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Description, ProviderName, Status)
        {
        }
    }
}
