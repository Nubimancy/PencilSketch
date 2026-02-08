namespace Nubimancy.CaravanFestival.Profitability;

using Microsoft.Inventory.Transfer;

tableextension 52020 TransferHeaderProfitExt extends "Transfer Header"
{
    fields
    {
        field(52020; PTERouteProfitabilityEntryNo.; Integer)
        {
            Caption = 'Route Profitability Entry No.';
            ToolTip = 'Specifies the route profitability entry linked to this transfer.';
            DataClassification = CustomerContent;
            TableRelation = "Route Profitability"."Entry No.";
        }
        field(52021; PTERouteCode; Code[20])
        {
            Caption = 'Route Code';
            ToolTip = 'Specifies the route code for profitability tracking.';
            DataClassification = CustomerContent;
        }
        field(52022; PTEEstimatedProfitabilityPct; Decimal)
        {
            Caption = 'Estimated Profitability %';
            ToolTip = 'Specifies the estimated profitability percentage for this transfer route.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
    }
}
