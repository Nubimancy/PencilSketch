namespace Nubimancy.TavernNetwork.CaskwardenHub;

tableextension 63002 LocationHubExt extends Location
{
    fields
    {
        field(63000; PTECaskwardenResourceNo.; Code[20])
        {
            Caption = 'Caskwarden Resource No.';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the Caskwarden hub manager assigned to this location.';
        }
        field(63001; PTEHubThroughput; Integer)
        {
            Caption = 'Hub Throughput';
            DataClassification = CustomerContent;
            MinValue = 0;
            ToolTip = 'Specifies the total barrels processed through this hub in the current period.';
        }
        field(63002; PTEHubQualityScore; Decimal)
        {
            Caption = 'Hub Quality Score';
            DataClassification = CustomerContent;
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the current quality score for this hub (0-100).';
        }
        field(63003; PTEHubProfitabilityPct.; Decimal)
        {
            Caption = 'Hub Profitability %';
            DataClassification = CustomerContent;
            DecimalPlaces = 1;
            ToolTip = 'Specifies the profitability percentage for this hub versus budget.';
        }
        field(63004; PTEActiveTavernCount; Integer)
        {
            Caption = 'Active Tavern Count';
            DataClassification = CustomerContent;
            MinValue = 0;
            ToolTip = 'Specifies the number of active taverns served from this hub.';
        }
        field(63005; PTEIsDistributionHub; Boolean)
        {
            Caption = 'Is Distribution Hub';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this location is a distribution hub in the Tavern Network.';
        }
    }
}
