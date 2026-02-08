namespace Nubimancy.CoreFoundation.Lunar;

table 80042 LunarEvent
{
    Caption = 'Lunar Event';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(10; EventDate; Date)
        {
            Caption = 'Event Date';
            ToolTip = 'Specifies the date of the astronomical event.';
        }
        field(20; EventType; Option)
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
        field(40; SilvaraPhase; Enum "Cycle Phase")
        {
            Caption = 'Silvara Phase';
            ToolTip = 'Specifies Silvara''s phase during this event.';
        }
        field(41; CoprusPhase; Enum "Cycle Phase")
        {
            Caption = 'Coprus Phase';
            ToolTip = 'Specifies Coprus''s phase during this event.';
        }
        field(50; Duration(Days); Integer)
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
