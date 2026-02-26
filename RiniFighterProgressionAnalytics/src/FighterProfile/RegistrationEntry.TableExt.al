namespace Nubimancy.FighterProgression.FighterProfile;

using Nubimancy.Exhibition.Event;

/// <summary>
/// Extends RegistrationEntry with fighter-specific progression and profiling fields
/// for career tracking, qualification scoring, and arena preference analytics.
/// </summary>
tableextension 54040 RiniFighterRegistration extends "Registration Entry"
{
    fields
    {
        field(54040; PTEFighterCode; Code[20])
        {
            Caption = 'Fighter Code';
            ToolTip = 'Specifies the unique fighter code identifying the registered fighter.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(54041; PTEQualificationScore; Decimal)
        {
            Caption = 'Qualification Score';
            ToolTip = 'Specifies the qualification score calculated for this fighter at the time of registration.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(54042; PTEPreferredArenaType; Code[20])
        {
            Caption = 'Preferred Arena Type';
            ToolTip = 'Specifies the fighter''s preferred arena type for this registration.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(54043; PTECareerPhase; Code[20])
        {
            Caption = 'Career Phase';
            ToolTip = 'Specifies the fighter''s current career phase at time of registration (e.g., Emerging, Peak, Veteran).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
