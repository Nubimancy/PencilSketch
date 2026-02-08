namespace Nubimancy.SportsBroadcasting.Integration;

using Nubimancy.Exhibition.Event;
using Nubimancy.CoreFoundation.Geographic;
using Nubimancy.SportsBroadcasting.Communication;

table 55050 EventBroadcastRecipient
{
    Caption = 'Event Broadcast Recipient';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EventNo; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event for which this broadcast recipient is configured.';
            TableRelation = EventHeader."No.";
        }
        field(2; CityCode; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city to receive event broadcasts.';
            TableRelation = City.Code;
        }
        field(3; BroadcastChannel; Enum BroadcastChannel)
        {
            Caption = 'Broadcast Channel';
            ToolTip = 'Specifies the channel through which broadcasts should be sent to this city.';
        }
        field(4; TargetViewership; Integer)
        {
            Caption = 'Target Viewership';
            ToolTip = 'Specifies the estimated or target viewership for this broadcast recipient.';
            MinValue = 0;
        }
    }

    keys
    {
        key(PK; EventNo, CityCode, BroadcastChannel)
        {
            Clustered = true;
        }
        key(CityKey; CityCode, EventNo)
        {
        }
    }
}
