namespace Nimbus.CoreFoundation.Communication.Protocols;

/// <summary>
/// Communication Protocol - defines magical communication standards
/// </summary>
table 80020 CommunicationProtocol
{
    Caption = 'Communication Protocol';
    DataClassification = CustomerContent;
    LookupPageId = CommunicationProtocolList;
    DrillDownPageId = CommunicationProtocolList;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Protocol Code';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(10; MessageType; Enum MessageType)
        {
            Caption = 'Message Type';
            DataClassification = CustomerContent;
        }
        field(11; DefaultPriority; Enum MessagePriority)
        {
            Caption = 'Default Priority';
            DataClassification = CustomerContent;
        }
        field(12; RequiresEncryption; Boolean)
        {
            Caption = 'Requires Encryption';
            DataClassification = CustomerContent;
        }
        field(13; RequiresAcknowledgment; Boolean)
        {
            Caption = 'Requires Acknowledgment';
            DataClassification = CustomerContent;
        }
        field(20; MaxTransmissionDistance; Decimal)
        {
            Caption = 'Max Transmission Distance';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(21; AverageDeliveryTime; Duration)
        {
            Caption = 'Average Delivery Time';
            DataClassification = CustomerContent;
        }
        field(30; MagicalEnergyRequired; Decimal)
        {
            Caption = 'Magical Energy Required';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(100; Blocked; Boolean)
        {
            Caption = 'Blocked';
            DataClassification = CustomerContent;
        }
        field(101; LastModifiedDateTime; DateTime)
        {
            Caption = 'Last Modified Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(MessageType; MessageType, DefaultPriority)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Description, MessageType)
        {
        }
    }

    trigger OnInsert()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;

    trigger OnModify()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;
}
