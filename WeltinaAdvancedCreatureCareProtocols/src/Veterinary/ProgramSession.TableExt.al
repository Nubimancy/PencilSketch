namespace Nubimancy.CreatureCare.Veterinary;

using Nubimancy.Exhibition.Education;

/// <summary>
/// Extends ProgramSession with creature interaction safety fields.
/// Adds interaction type, visitor group limit, and safety briefing flag
/// so that educational sessions involving live creatures enforce welfare and visitor safety protocols.
/// </summary>
tableextension 56044 WeltinaProgramSession extends ProgramSession
{
    fields
    {
        field(56044; CreatureInteractionType; Code[20])
        {
            Caption = 'Creature Interaction Type';
            ToolTip = 'Specifies the type of creature interaction for this session (e.g., OBSERVE, HANDLE, FEED).';
            DataClassification = CustomerContent;
        }
        field(56045; MaxVisitorGroup; Integer)
        {
            Caption = 'Max Visitor Group Size';
            ToolTip = 'Specifies the maximum number of visitors permitted in a single group for this session.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(56046; SafetyBriefingRequired; Boolean)
        {
            Caption = 'Safety Briefing Required';
            ToolTip = 'Specifies whether a safety briefing must be completed before visitors participate in this session.';
            DataClassification = CustomerContent;
        }
    }
}
