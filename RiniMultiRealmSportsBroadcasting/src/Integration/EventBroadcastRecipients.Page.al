namespace Nubimancy.SportsBroadcasting.Integration;

page 55050 EventBroadcastRecipients
{
    PageType = ListPart;
    SourceTable = EventBroadcastRecipient;
    Caption = 'Event Broadcast Recipients';
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(CityCode; Rec.CityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city to receive event broadcasts.';
                }
                field(BroadcastChannel; Rec.BroadcastChannel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the channel through which broadcasts should be sent to this city.';
                }
                field(TargetViewership; Rec.TargetViewership)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated or target viewership for this broadcast recipient.';
                }
            }
        }
    }
}
