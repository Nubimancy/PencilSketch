namespace Nubimancy.MysticalRoute.Migration;

/// <summary>
/// Stores inbound creature migration alerts received from WeltinaMultiHabitatManagement
/// via the OnCreatureMigrationUpdated integration event. Each record represents an active
/// migration corridor that may intersect with route segments and should be surfaced as a
/// hazard flag on affected routes.
/// </summary>
table 50005 CreatureMigrationAlert
{
    Caption = 'Creature Migration Alert';
    DataClassification = CustomerContent;
    DrillDownPageId = "Creature Migration Alert List";
    LookupPageId = "Creature Migration Alert List";

    fields
    {
        field(1; AlertNo.; Code[20])
        {
            Caption = 'Alert No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique number for this migration alert.';
        }
        field(2; Species; Code[20])
        {
            Caption = 'Species';
            ToolTip = 'Specifies the species code of the migrating creature population.';
        }
        field(10; CorridorFrom; Code[20])
        {
            Caption = 'Corridor From';
            TableRelation = Location.Code;
            ToolTip = 'Specifies the origin location code of the migration corridor.';
        }
        field(11; CorridorTo; Code[20])
        {
            Caption = 'Corridor To';
            TableRelation = Location.Code;
            ToolTip = 'Specifies the destination location code of the migration corridor.';
        }
        field(20; Severity; Integer)
        {
            Caption = 'Severity';
            MinValue = 1;
            MaxValue = 5;
            ToolTip = 'Specifies the hazard severity of this migration (1 = minor, 5 = critical).';
        }
        field(30; ReceivedDateTime; DateTime)
        {
            Caption = 'Received Date/Time';
            Editable = false;
            ToolTip = 'Specifies the date and time when this alert was received from Weltina''s system.';
        }
        field(31; MigrationDate; Date)
        {
            Caption = 'Migration Date';
            ToolTip = 'Specifies the date on which the migration event was observed or updated.';
        }
        field(40; RouteCode; Code[20])
        {
            Caption = 'Route Code';
            TableRelation = "Route Segment Detail".RouteCode;
            ToolTip = 'Specifies the route code of the segment affected by this migration corridor, if identified.';
        }
        field(50; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional context about this migration alert for route planners.';
        }
        field(60; Acknowledged; Boolean)
        {
            Caption = 'Acknowledged';
            ToolTip = 'Specifies whether a route planner has reviewed and acknowledged this alert.';
        }
    }

    keys
    {
        key(PK; AlertNo.)
        {
            Clustered = true;
        }
        key(SeverityKey; Severity, MigrationDate)
        {
        }
        key(CorridorKey; CorridorFrom, CorridorTo)
        {
        }
        key(RouteKey; RouteCode)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; AlertNo., Species, Severity, MigrationDate)
        {
        }
        fieldgroup(Brick; AlertNo., Species, CorridorFrom, CorridorTo, Severity)
        {
        }
    }
}
