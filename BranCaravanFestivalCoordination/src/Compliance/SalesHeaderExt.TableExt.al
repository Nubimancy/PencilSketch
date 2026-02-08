namespace Nubimancy.CaravanFestival.Compliance;

using Microsoft.Sales.Document;
using Nubimancy.CaravanFestival.MarketAnalysis;

tableextension 52010 SalesHeaderComplianceExt extends "Sales Header"
{
    fields
    {
        field(52010; PTECulturalComplianceStatus; Enum "Compliance Status")
        {
            Caption = 'Cultural Compliance Status';
            ToolTip = 'Specifies the cultural compliance validation status for this sales order.';
            DataClassification = CustomerContent;
        }
        field(52011; PTEComplianceCheckDate; DateTime)
        {
            Caption = 'Compliance Check Date';
            ToolTip = 'Specifies when the last compliance check was performed.';
            DataClassification = CustomerContent;
        }
        field(52012; PTEComplianceRuleNo.; Code[20])
        {
            Caption = 'Compliance Rule No.';
            ToolTip = 'Specifies the compliance rule that was applied or violated.';
            DataClassification = CustomerContent;
            TableRelation = "Cultural Compliance Rule"."Rule No.";
        }
        field(52013; PTEProfitabilityPct; Decimal)
        {
            Caption = 'Profitability %';
            ToolTip = 'Specifies the calculated profitability percentage for this order.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(52014; PTERouteCode; Code[20])
        {
            Caption = 'Route Code';
            ToolTip = 'Specifies the route associated with this sales order for profitability analysis.';
            DataClassification = CustomerContent;
        }
    }
}
