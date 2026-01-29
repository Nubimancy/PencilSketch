namespace Nubimancy.Exhibition.Event;

tableextension 82001 InteractionLogEntryExt extends "Interaction Log Entry"
{
    fields
    {
        field(82000; "Interaction Type"; Enum InteractionType)
        {
            Caption = 'Interaction Type';
            ToolTip = 'Specifies the type of interaction that occurred.';
            DataClassification = CustomerContent;
        }
        field(82001; "Relationship Tier Context"; Text[50])
        {
            Caption = 'Relationship Tier Context';
            ToolTip = 'Specifies the relationship tier context at the time of the interaction.';
            DataClassification = CustomerContent;
        }
    }
}
