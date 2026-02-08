namespace Nubimancy.FighterProgression.HealthInjury;

using Nubimancy.Tournament.Arena;

table 54005 ClearanceArenaRestriction
{
    Caption = 'Clearance Arena Restriction';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ClearanceNo; Integer)
        {
            Caption = 'Clearance No.';
            TableRelation = MedicalClearance."Entry No.";
            ToolTip = 'Specifies the medical clearance entry number.';
        }
        field(2; ArenaCode; Code[20])
        {
            Caption = 'Arena Code';
            TableRelation = ArenaProfile.Code;
            ToolTip = 'Specifies the arena code from which the fighter is restricted.';
        }
        field(10; RestrictionReason; Text[250])
        {
            Caption = 'Restriction Reason';
            ToolTip = 'Specifies the reason for restricting the fighter from this arena.';
        }
    }

    keys
    {
        key(PK; ClearanceNo, ArenaCode)
        {
            Clustered = true;
        }
        key(ArenaKey; ArenaCode)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ArenaCode, RestrictionReason)
        {
        }
    }
}
