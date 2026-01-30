namespace Nubimancy.TavernNetwork.CaskwardenHub;

using Nubimancy.TavernNetwork.TavernProfile;

tableextension 63001 "Resource Caskwarden Ext" extends Resource
{
    fields
    {
        field(63000; "Is Caskwarden"; Boolean)
        {
            Caption = 'Is Caskwarden';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this resource is a Caskwarden hub manager.';
        }
        field(63001; "Hub Location Code"; Code[10])
        {
            Caption = 'Hub Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the hub location managed by this Caskwarden.';
        }
        field(63002; "Territory Description"; Text[250])
        {
            Caption = 'Territory Description';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the territory and responsibility area for this Caskwarden.';
        }
        field(63003; "Current Rating"; Enum "Caskwarden Rating")
        {
            Caption = 'Current Rating';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current performance rating for this Caskwarden.';
        }
        field(63004; "Last Review Date"; Date)
        {
            Caption = 'Last Review Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date of the most recent performance review.';
        }
        field(63005; "Taverns Managed"; Integer)
        {
            Caption = 'Taverns Managed';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the number of taverns in this Caskwarden territory.';
        }
        field(63006; "Overall Performance Score"; Decimal)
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
