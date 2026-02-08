namespace Nubimancy.CoreFoundation.Communication;

tableextension 80010 InteractionLogEntryExt extends "Interaction Log Entry"
{
    fields
    {
        field(80000; SourceRealmCode; Code[10])
        {
            Caption = 'Source Realm Code';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the realm where the communication originated.';
        }
        field(80001; DestinationRealmCode; Code[10])
        {
            Caption = 'Destination Realm Code';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the destination realm for the communication.';
        }
        field(80002; ProtocolCode; Code[20])
        {
            Caption = 'Protocol Code';
            DataClassification = CustomerContent;
            TableRelation = "Communication Protocol".Code;
            ToolTip = 'Specifies the communication protocol used.';
        }
        field(80003; CrossBusiness; Boolean)
        {
            Caption = 'Cross Business';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this was a cross-business communication between different heroes.';
        }
    }
}
