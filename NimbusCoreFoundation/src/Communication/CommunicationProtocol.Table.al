namespace Nubimancy.CoreFoundation.Communication;

table 80052 "Communication Protocol"
{
    Caption = 'Communication Protocol';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this communication protocol.';
        }
        field(10; "Protocol Type"; Option)
        {
            Caption = 'Protocol Type';
            OptionMembers = " ",Magical,Physical,Scrying,Portal;
            OptionCaption = ' ,Magical,Physical,Scrying,Portal';
            ToolTip = 'Specifies the type of communication channel.';
        }
        field(20; "Max Distance (km)"; Decimal)
        {
            Caption = 'Max Distance (km)';
            MinValue = 0;
            ToolTip = 'Specifies the maximum effective range of this protocol.';
        }
        field(30; "Reliability Pct"; Decimal)
        {
            Caption = 'Reliability %';
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the reliability percentage of message delivery.';
        }
        field(40; "Cost Per Message"; Decimal)
        {
            Caption = 'Cost Per Message';
            MinValue = 0;
            ToolTip = 'Specifies the cost per message sent using this protocol.';
        }
        field(50; Active; Boolean)
        {
            Caption = 'Active';
            InitValue = true;
            ToolTip = 'Specifies whether this protocol is currently operational.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description, "Protocol Type")
        {
        }
    }
}
