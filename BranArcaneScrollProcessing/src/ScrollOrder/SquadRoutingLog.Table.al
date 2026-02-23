namespace Nubimancy.ArcaneScroll.ScrollOrder;

using Nubimancy.MysticalRoute.Squad;

/// <summary>
/// Records the squad evaluation performed by SquadProximityRouter for each
/// scroll order routing decision.  One row is written per squad evaluated,
/// with a flag indicating which squad was ultimately assigned.
/// Provides full traceability of the nearest-squad routing algorithm.
/// </summary>
table 51007 SquadRoutingLog
{
    Caption = 'Squad Routing Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; LogEntryNo; Integer)
        {
            Caption = 'Log Entry No.';
            ToolTip = 'Specifies the unique auto-incrementing entry number for this routing log record.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; ScrollOrderEntryNo; Integer)
        {
            Caption = 'Scroll Order Entry No.';
            ToolTip = 'Specifies the scroll order entry number for which this routing evaluation was performed.';
            DataClassification = CustomerContent;
            TableRelation = "Scroll Order".EntryNo;
        }
        field(10; EvaluatedSquadNo; Code[20])
        {
            Caption = 'Evaluated Squad No.';
            ToolTip = 'Specifies the squad that was evaluated in this routing step.';
            DataClassification = CustomerContent;
            TableRelation = CaravanSquad.SquadNo;
        }
        field(11; EvaluatedSquadName; Text[100])
        {
            Caption = 'Evaluated Squad Name';
            ToolTip = 'Specifies the name of the evaluated squad at the time of routing (snapshot).';
            DataClassification = CustomerContent;
        }
        field(12; SquadBaseLocationCode; Code[10])
        {
            Caption = 'Squad Base Location Code';
            ToolTip = 'Specifies the base location of the evaluated squad at the time of routing (snapshot).';
            DataClassification = CustomerContent;
        }
        field(20; OrderOriginRealm; Text[100])
        {
            Caption = 'Order Origin Realm';
            ToolTip = 'Specifies the realm the scroll order originated from, used as the proximity reference point.';
            DataClassification = CustomerContent;
        }
        field(30; ProximityScore; Decimal)
        {
            Caption = 'Proximity Score';
            ToolTip = 'Specifies the calculated proximity score for the evaluated squad. Lower scores indicate closer proximity to the order origin.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 4;
        }
        field(40; Assigned; Boolean)
        {
            Caption = 'Assigned';
            ToolTip = 'Specifies whether this squad was selected as the assigned squad for the scroll order.';
            DataClassification = CustomerContent;
        }
        field(50; RoutingDateTime; DateTime)
        {
            Caption = 'Routing Date/Time';
            ToolTip = 'Specifies the date and time the routing evaluation was performed.';
            DataClassification = CustomerContent;
        }
        field(60; RoutedByUserID; Code[50])
        {
            Caption = 'Routed By User ID';
            ToolTip = 'Specifies the user ID who triggered the routing calculation.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; LogEntryNo)
        {
            Clustered = true;
        }
        key(OrderKey; ScrollOrderEntryNo, ProximityScore)
        {
        }
        key(SquadKey; EvaluatedSquadNo, RoutingDateTime)
        {
        }
        key(AssignedKey; Assigned, ScrollOrderEntryNo)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; LogEntryNo, ScrollOrderEntryNo, EvaluatedSquadNo, ProximityScore, Assigned)
        {
        }
    }
}
