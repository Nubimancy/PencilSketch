namespace Nubimancy.CoreFoundation.Communication;

tableextension 80010 InteractionLogEntryExt extends "Interaction Log Entry"
{
    fields
    {
        field(80000; NIMSourceRealmCode; Code[10])
        {
            Caption = 'Source Realm Code';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the realm where the communication originated.';
        }
        field(80001; NIMDestinationRealmCode; Code[10])
        {
            Caption = 'Destination Realm Code';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the destination realm for the communication.';
        }
        field(80002; NIMProtocolCode; Code[20])
        {
            Caption = 'Protocol Code';
            DataClassification = CustomerContent;
            TableRelation = "Communication Protocol".Code;
            ToolTip = 'Specifies the communication protocol used.';
        }
        field(80003; NIMCrossBusiness; Boolean)
        {
            Caption = 'Cross Business';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this was a cross-business communication between different heroes.';
        }
    }
}
