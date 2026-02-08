namespace Nubimancy.MysticalRoute.Route;

using Nubimancy.CoreFoundation.Geographic;
using Nubimancy.Supply.Setup;
using Nubimancy.Supply.Logistics;
using Nubimancy.Supply.Route;

/// <summary>
/// Breaks routes into legs with geographic and difficulty data.
/// Extends the NimbusSupply RouteSegment concept with advanced difficulty scoring.
/// </summary>
table 50001 RouteSegmentDetail
{
    Caption = 'Route Segment Detail';
    DataClassification = CustomerContent;

    fields
    {
        field(1; RouteCode; Code[20])
        {
            Caption = 'Route Code';
            ToolTip = 'Specifies the route code this detail belongs to.';
            DataClassification = CustomerContent;
            TableRelation = "Route Header".Code;
        }
        field(2; SegmentNo; Integer)
        {
            Caption = 'Segment No.';
            ToolTip = 'Specifies the segment number within the route.';
            DataClassification = CustomerContent;
        }
        field(10; FromLocationCode; Code[10])
        {
            Caption = 'From Location Code';
            ToolTip = 'Specifies the starting location for this segment.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(11; ToLocationCode; Code[10])
        {
            Caption = 'To Location Code';
            ToolTip = 'Specifies the ending location for this segment.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(12; FromCityCode; Code[20])
        {
            Caption = 'From City Code';
            ToolTip = 'Specifies the origin city for this segment.';
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
        field(13; ToCityCode; Code[20])
        {
            Caption = 'To City Code';
            ToolTip = 'Specifies the destination city for this segment.';
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
        field(20; Distance(km); Decimal)
        {
            Caption = 'Distance (km)';
            ToolTip = 'Specifies the distance of this segment in kilometers.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(21; BaseTransitTime(Hours); Decimal)
        {
            Caption = 'Base Transit Time (Hours)';
            ToolTip = 'Specifies the base transit time for this segment in hours before difficulty adjustments.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(22; AdjustedTransitTime(Hours); Decimal)
        {
            Caption = 'Adjusted Transit Time (Hours)';
            ToolTip = 'Specifies the transit time adjusted for difficulty, lunar cycle, and challenges.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(30; ElevationGain(m); Decimal)
        {
            Caption = 'Elevation Gain (m)';
            ToolTip = 'Specifies the elevation gain in meters for this segment.';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 0;
        }
        field(31; ChallengeType; Enum "Geographic Challenge Type")
        {
            Caption = 'Challenge Type';
            ToolTip = 'Specifies the geographic challenge type for this segment.';
            DataClassification = CustomerContent;
        }
        field(32; HasMagicalBarrier; Boolean)
        {
            Caption = 'Has Magical Barrier';
            ToolTip = 'Specifies whether this segment has magical barriers requiring special navigation.';
            DataClassification = CustomerContent;
        }
        field(40; DifficultyScore; Integer)
        {
            Caption = 'Difficulty Score';
            ToolTip = 'Specifies the calculated difficulty score for this segment.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(41; DifficultyLevel; Enum RouteDifficultyLevel)
        {
            Caption = 'Difficulty Level';
            ToolTip = 'Specifies the difficulty level derived from the difficulty score.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(42; LunarAdjustedDifficulty; Enum RouteDifficultyLevel)
        {
            Caption = 'Lunar Adjusted Difficulty';
            ToolTip = 'Specifies the difficulty level adjusted for lunar cycle dangers.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50; TransportMode; Enum TransportMode)
        {
            Caption = 'Transport Mode';
            ToolTip = 'Specifies the transport mode for this segment.';
            DataClassification = CustomerContent;
        }
        field(51; PortalServiceCode; Code[20])
        {
            Caption = 'Portal Service Code';
            ToolTip = 'Specifies the portal service used for this segment if transport mode is Portal.';
            DataClassification = CustomerContent;
        }
        field(60; CostMultiplier; Decimal)
        {
            Caption = 'Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier for this segment based on difficulty.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(61; EstimatedCost; Decimal)
        {
            Caption = 'Estimated Cost';
            ToolTip = 'Specifies the estimated cost for traversing this segment.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(70; CustomsRequired; Boolean)
        {
            Caption = 'Customs Required';
            ToolTip = 'Specifies whether customs clearance is required at this segment boundary.';
            DataClassification = CustomerContent;
        }
        field(71; CustomsDelay(Days); Integer)
        {
            Caption = 'Customs Delay (Days)';
            ToolTip = 'Specifies the customs clearance delay in days.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(72; CustomsNotes; Text[250])
        {
            Caption = 'Customs Notes';
            ToolTip = 'Specifies notes about customs requirements for this segment.';
            DataClassification = CustomerContent;
        }
        field(80; LunarWarning; Text[250])
        {
            Caption = 'Lunar Warning';
            ToolTip = 'Specifies any lunar cycle warning applicable to this segment.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(90; SequenceOrder; Integer)
        {
            Caption = 'Sequence Order';
            ToolTip = 'Specifies the order of this segment in the route sequence.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; RouteCode, SegmentNo)
        {
            Clustered = true;
        }
        key(SequenceKey; RouteCode, SequenceOrder)
        {
        }
        key(DifficultyKey; DifficultyLevel)
        {
        }
        key(ByRoute; RouteCode)
        {
            SumIndexFields = "Distance (km)", "Base Transit Time (Hours)", "Adjusted Transit Time (Hours)", "Elevation Gain (m)", "Estimated Cost";
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; RouteCode, SegmentNo, FromLocationCode, ToLocationCode, DifficultyLevel)
        {
        }
    }
}
