namespace Nubimancy.Tournament.Integration;

using Nubimancy.Exhibition.Event;

/// <summary>
/// Extends EventHeader with tournament-specific fields for bracket assignment
/// and environmental risk classification.
/// </summary>
tableextension 53040 RiniEventHeader extends "Event Header"
{
    fields
    {
        field(53040; PTETournamentBracketCode; Code[20])
        {
            Caption = 'Tournament Bracket Code';
            ToolTip = 'Specifies the bracket code assigned to this tournament event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53041; PTEQualificationRequired; Boolean)
        {
            Caption = 'Qualification Required';
            ToolTip = 'Specifies whether fighters must meet qualification criteria to register for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53042; PTEEnvironmentalRiskClass; Integer)
        {
            Caption = 'Environmental Risk Class';
            ToolTip = 'Specifies the environmental risk class for this event (1 = lowest, 5 = highest).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 1;
            MaxValue = 5;
        }
    }
}
