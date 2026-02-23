namespace Nubimancy.ArcaneScroll.ScrollOrder;

using Nubimancy.MysticalRoute.Squad;

/// <summary>
/// Extends ScrollOrder with an assigned squad field so that SquadProximityRouter
/// can record which active CaravanSquad has been selected to fulfil the scroll delivery.
/// Also stores the routing score of the winning squad for auditability.
/// </summary>
tableextension 51005 ScrollOrderSquadExt extends "Scroll Order"
{
    fields
    {
        field(51020; PTEAssignedSquadNo; Code[20])
        {
            Caption = 'Assigned Squad No.';
            ToolTip = 'Specifies the caravan squad assigned to fulfil this scroll delivery order, selected by the proximity routing algorithm.';
            DataClassification = CustomerContent;
            TableRelation = CaravanSquad.SquadNo;
        }
        field(51021; PTEAssignedSquadName; Text[100])
        {
            Caption = 'Assigned Squad Name';
            ToolTip = 'Specifies the name of the assigned caravan squad (snapshot at time of assignment).';
            DataClassification = CustomerContent;
        }
        field(51022; PTERoutingScore; Decimal)
        {
            Caption = 'Routing Score';
            ToolTip = 'Specifies the proximity score of the assigned squad. Lower values indicate the squad base is closer to the order origin realm.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 4;
        }
        field(51023; PTERoutingDateTime; DateTime)
        {
            Caption = 'Routing Date/Time';
            ToolTip = 'Specifies the date and time the squad proximity routing was last run for this order.';
            DataClassification = CustomerContent;
        }
    }
}
