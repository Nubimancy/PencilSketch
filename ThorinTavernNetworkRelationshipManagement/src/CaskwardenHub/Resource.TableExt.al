namespace Nubimancy.TavernNetwork.CaskwardenHub;

using Nubimancy.TavernNetwork.TavernProfile;

tableextension 63001 ResourceCaskwardenExt extends Resource
{
    fields
    {
        field(63000; IsCaskwarden; Boolean)
        {
            Caption = 'Is Caskwarden';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this resource is a Caskwarden hub manager.';
        }
        field(63001; HubLocationCode; Code[10])
        {
            Caption = 'Hub Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the hub location managed by this Caskwarden.';
        }
        field(63002; TerritoryDescription; Text[250])
        {
            Caption = 'Territory Description';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the territory and responsibility area for this Caskwarden.';
        }
        field(63003; CurrentRating; Enum "Caskwarden Rating")
        {
            Caption = 'Current Rating';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current performance rating for this Caskwarden.';
        }
        field(63004; LastReviewDate; Date)
        {
            Caption = 'Last Review Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date of the most recent performance review.';
        }
        field(63005; TavernsManaged; Integer)
        {
            Caption = 'Taverns Managed';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the number of taverns in this Caskwarden territory.';
        }
        field(63006; OverallPerformanceScore; Decimal)
        {
            Caption = 'Overall Performance Score';
            DataClassification = CustomerContent;
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the latest overall performance score (0-100).';
        }
    }
}
