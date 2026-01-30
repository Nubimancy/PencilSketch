namespace Nubimancy.FighterProgression.HealthInjury;

using Nubimancy.FighterProgression.FighterProfile;

table 54003 "Injury Record"
{
    Caption = 'Injury Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this injury record.';
        }
        field(2; "Fighter Resource No."; Code[20])
        {
            Caption = 'Fighter Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the injured fighter.';
        }
        field(3; "Injury Date"; Date)
        {
            Caption = 'Injury Date';
            ToolTip = 'Specifies the date the injury occurred.';
        }
        field(4; "Injury Description"; Text[250])
        {
            Caption = 'Injury Description';
            ToolTip = 'Specifies a description of the injury.';
        }
        field(5; "Injury Type"; Text[50])
        {
            Caption = 'Injury Type';
            ToolTip = 'Specifies the type of injury (e.g., Concussion, Fracture, Laceration).';
        }
        field(6; "Body Region"; Text[50])
        {
            Caption = 'Body Region';
            ToolTip = 'Specifies the body region affected (e.g., Head, Torso, Limb).';
        }
        field(10; Severity; Enum "Injury Severity")
        {
            Caption = 'Severity';
            ToolTip = 'Specifies the severity level of the injury.';
        }
        field(11; "Recovery Weeks Estimate"; Integer)
        {
            Caption = 'Recovery Weeks Estimate';
            ToolTip = 'Specifies the estimated recovery time in weeks (Minor=1-2, Moderate=3-6, Serious=8-26, Critical=26+).';
            MinValue = 0;
        }
        field(12; "Recovery Start Date"; Date)
        {
            Caption = 'Recovery Start Date';
            ToolTip = 'Specifies the date recovery began.';
        }
        field(13; "Expected Return Date"; Date)
        {
            Caption = 'Expected Return Date';
            ToolTip = 'Specifies the expected date of return to competition.';
        }
        field(14; "Actual Return Date"; Date)
        {
            Caption = 'Actual Return Date';
            ToolTip = 'Specifies the actual date the fighter returned to competition.';
        }
        field(20; "Arena Code"; Code[20])
        {
            Caption = 'Arena Code';
            ToolTip = 'Specifies the arena where the injury occurred.';
        }
        field(21; "Arena Name"; Text[100])
        {
            Caption = 'Arena Name';
            ToolTip = 'Specifies the name of the arena where the injury occurred.';
        }
        field(22; "Match Record No."; Code[20])
        {
            Caption = 'Match Record No.';
            ToolTip = 'Specifies the match record number from Tournament Brackets.';
        }
        field(23; "Match Context"; Text[250])
        {
            Caption = 'Match Context';
            ToolTip = 'Specifies the context in which the injury occurred during the match.';
        }
        field(30; "Is Active"; Boolean)
        {
            Caption = 'Is Active';
            ToolTip = 'Specifies whether this injury is currently active (not fully recovered).';
        }
        field(31; "Pattern Alert"; Boolean)
        {
            Caption = 'Pattern Alert';
            ToolTip = 'Specifies whether a cumulative injury pattern alert has been triggered.';
        }
        field(32; "Pattern Alert Description"; Text[250])
        {
            Caption = 'Pattern Alert Description';
            ToolTip = 'Specifies the description of the cumulative injury pattern alert.';
        }
        field(40; "Healer Name"; Text[100])
        {
            Caption = 'Healer Name';
            ToolTip = 'Specifies the name of the healer who treated the injury.';
        }
        field(41; "Healer Notes"; Text[250])
        {
            Caption = 'Healer Notes';
            ToolTip = 'Specifies notes from the treating healer.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Fighter; "Fighter Resource No.", "Injury Date")
        {
        }
        key(ActiveInjuries; "Fighter Resource No.", "Is Active")
        {
        }
        key(BodyRegion; "Fighter Resource No.", "Body Region", "Injury Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Fighter Resource No.", "Injury Type", Severity)
        {
        }
    }

    trigger OnInsert()
    begin
        DetectInjuryPattern();
    end;

    /// Detects cumulative injury patterns (e.g., 3+ head injuries in 12 months).
    local procedure DetectInjuryPattern()
    var
        InjuryRecord: Record "Injury Record";
        PatternCount: Integer;
    begin
        if "Body Region" = '' then
            exit;

        InjuryRecord.SetRange("Fighter Resource No.", "Fighter Resource No.");
        InjuryRecord.SetRange("Body Region", "Body Region");
        InjuryRecord.SetFilter("Injury Date", '%1..%2', CalcDate('<-12M>', "Injury Date"), "Injury Date");
        PatternCount := InjuryRecord.Count();

        // 2 per year threshold for same body region; this is the 3rd
        if PatternCount >= 2 then begin
            "Pattern Alert" := true;
            "Pattern Alert Description" :=
                StrSubstNo('%1 %2 injuries in 12 months exceeds safety threshold (2 per year)',
                    PatternCount + 1, "Body Region");
        end;
    end;
}
