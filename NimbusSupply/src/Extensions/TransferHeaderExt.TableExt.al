namespace Nimbus.Supply.Extensions;

using Nimbus.Supply.RoutePlanning;
using Nimbus.Supply.FleetManagement;

/// <summary>
/// Extends BC's Transfer Header table with Nimbus Supply fields
/// </summary>
tableextension 81003 TransferHeaderExt extends "Transfer Header"
{
    fields
    {
        field(81000; NIMRouteCode; Code[20])
        {
            Caption = 'Route Code';
            DataClassification = CustomerContent;
            TableRelation = Route;
        }
        field(81001; NIMCaravanTeamCode; Code[20])
        {
            Caption = 'Caravan Team Code';
            DataClassification = CustomerContent;
            TableRelation = CaravanTeam;
        }
        field(81002; NIMPreservationVerified; Boolean)
        {
            Caption = 'Preservation Verified';
            DataClassification = CustomerContent;
        }
        field(81003; NIMSpecialHandlingNotes; Text[250])
        {
            Caption = 'Special Handling Notes';
            DataClassification = CustomerContent;
        }
        field(81004; NIMEstimatedTransitTime; Duration)
        {
            Caption = 'Estimated Transit Time';
            DataClassification = CustomerContent;
        }
    }
}
