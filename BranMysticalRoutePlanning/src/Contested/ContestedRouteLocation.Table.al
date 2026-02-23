namespace Nubimancy.MysticalRoute.Contested;

/// <summary>
/// Named contested territory locations such as the Ashen Marches, Coral Straits, and similar
/// disputed areas that route segments may cross. Provides a master entity for contested locations
/// so that permit requirements, conflict status, and kingdom involvement are traceable per
/// named territory rather than described as free text on route or permit records.
/// Links to DualKingdomPermit to identify which permits govern access to each location.
/// </summary>
table 50025 ContestedRouteLocation
{
    Caption = 'Contested Route Location';
    DataClassification = CustomerContent;
    LookupPageId = ContestedRouteLocationList;
    DrillDownPageId = ContestedRouteLocationList;

    fields
    {
        field(1; LocationCode; Code[20])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the unique code identifying this contested territory location.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; LocationName; Text[100])
        {
            Caption = 'Location Name';
            ToolTip = 'Specifies the common name of this contested territory (e.g. Ashen Marches, Coral Straits).';
            DataClassification = CustomerContent;
        }
        field(10; KingdomACode; Code[10])
        {
            Caption = 'Kingdom A Code';
            ToolTip = 'Specifies the first kingdom that lays claim to or borders this contested location.';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region".Code;
        }
        field(11; KingdomBCode; Code[10])
        {
            Caption = 'Kingdom B Code';
            ToolTip = 'Specifies the second kingdom that lays claim to or borders this contested location.';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region".Code;
        }
        field(20; ContestedRouteType; Enum ContestedRouteType)
        {
            Caption = 'Contested Route Type';
            ToolTip = 'Specifies the type of contested status for this location (e.g. Disputed Border, Active Conflict, Ceasefire Zone).';
            DataClassification = CustomerContent;
        }
        field(30; ActiveConflict; Boolean)
        {
            Caption = 'Active Conflict';
            ToolTip = 'Specifies whether this location is currently under active conflict. When true, route planners are warned and additional permit checks apply.';
            DataClassification = CustomerContent;
        }
        field(40; ConflictStartDate; Date)
        {
            Caption = 'Conflict Start Date';
            ToolTip = 'Specifies the date on which the conflict or disputed status began.';
            DataClassification = CustomerContent;
        }
        field(50; RequiredPermitNo; Code[20])
        {
            Caption = 'Required Permit No.';
            ToolTip = 'Specifies the Dual Kingdom Permit required to traverse this contested location. Leave blank if no permit is currently required.';
            DataClassification = CustomerContent;
            TableRelation = DualKingdomPermit.PermitNo;
        }
        field(60; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional context about this contested location, such as historical background or seasonal access restrictions.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; LocationCode)
        {
            Clustered = true;
        }
        key(ConflictStatusKey; ActiveConflict, ContestedRouteType)
        {
        }
        key(KingdomsKey; KingdomACode, KingdomBCode)
        {
        }
        key(PermitKey; RequiredPermitNo)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; LocationCode, LocationName, KingdomACode, KingdomBCode, ContestedRouteType, ActiveConflict)
        {
        }
    }
}
