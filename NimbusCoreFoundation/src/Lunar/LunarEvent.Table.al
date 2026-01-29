namespace Nubimancy.CoreFoundation.Lunar;

table 80042 "Lunar Event"
{
    Caption = 'Lunar Event';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(10; "Event Date"; Date)
        {
            Caption = 'Event Date';
            ToolTip = 'Specifies the date of the astronomical event.';
        }
        field(20; "Event Type"; Option)
        {
            Caption = 'Event Type';
            OptionMembers = " ",Conjunction,Eclipse,DualFullMoon,DualNewMoon;
            OptionCaption = ' ,Conjunction,Eclipse,Dual Full Moon,Dual New Moon';
            ToolTip = 'Specifies the type of astronomical event.';
        }
        field(30; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this astronomical event.';
        }
        field(40; "Silvara Phase"; Enum "Cycle Phase")
        {
            Caption = 'Silvara Phase';
            ToolTip = 'Specifies Silvara''s phase during this event.';
        }
        field(41; "Coprus Phase"; Enum "Cycle Phase")
        {
            Caption = 'Coprus Phase';
            ToolTip = 'Specifies Coprus''s phase during this event.';
        }
        field(50; "Duration (Days)"; Integer)
        {
            Caption = 'Duration (Days)';
            MinValue = 1;
            ToolTip = 'Specifies how many days this event lasts.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(DateKey; "Event Date")
        {
        }
    }
}
