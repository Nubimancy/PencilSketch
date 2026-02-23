namespace Nubimancy.MysticalRoute.Squad;

using Nubimancy.Supply.Route;

/// <summary>
/// Extends the NimbusSupply RouteHeader with a CaravanSquad assignment so each active route
/// is clearly owned by a specific squad. Required by nearest-squad routing (GAP-023) and
/// guard assignment (GAP-043).
/// </summary>
tableextension 50028 RouteHeaderSquadExt extends "Route Header"
{
    fields
    {
        field(50020; PTESquadNo; Code[20])
        {
            Caption = 'Squad No.';
            ToolTip = 'Specifies the caravan squad assigned to operate this route.';
            DataClassification = CustomerContent;
            TableRelation = CaravanSquad.SquadNo;
        }
    }
}
