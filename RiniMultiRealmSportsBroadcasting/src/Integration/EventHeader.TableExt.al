namespace Nubimancy.SportsBroadcasting.Integration;

using Nubimancy.Exhibition.Event;

/// <summary>
/// Extends EventHeader with broadcast control fields for multi-realm sports event coverage,
/// including priority routing, tavern network inclusion, and message tracking.
/// </summary>
tableextension 55047 RiniBroadcastEventHeader extends "Event Header"
{
    fields
    {
        field(55047; PTEBroadcastEnabled; Boolean)
        {
            Caption = 'Broadcast Enabled';
            ToolTip = 'Specifies whether this event is enabled for multi-realm broadcast distribution.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55048; PTEBroadcastPriority; Option)
        {
            Caption = 'Broadcast Priority';
            ToolTip = 'Specifies the broadcast priority for this event (Normal, High, or Urgent).';
            ApplicationArea = All;
            OptionMembers = Normal,High,Urgent;
            OptionCaption = 'Normal,High,Urgent';
            DataClassification = CustomerContent;
        }
        field(55049; PTETavernNetworkIncluded; Boolean)
        {
            Caption = 'Tavern Network Included';
            ToolTip = 'Specifies whether this event is distributed to the tavern broadcast network.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55050; PTELastBroadcastMessageNo; Code[20])
        {
            Caption = 'Last Broadcast Message No.';
            ToolTip = 'Specifies the message number of the last broadcast sent for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
