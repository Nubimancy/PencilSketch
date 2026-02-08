namespace Nubimancy.FighterProgression.HealthInjury;

using Nubimancy.FighterProgression.FighterProfile;

table 54003 InjuryRecord
{
    Caption = 'Injury Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this injury record.';
        }
        field(2; FighterResourceNo.; Code[20])
        {
            Caption = 'Fighter Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the injured fighter.';
        }
        field(3; InjuryDate; Date)
        {
            Caption = 'Injury Date';
            ToolTip = 'Specifies the date the injury occurred.';
        }
        field(4; InjuryDescription; Text[250])
        {
            Caption = 'Injury Description';
            ToolTip = 'Specifies a description of the injury.';
        }
        field(5; InjuryType; Enum InjuryType)
        {
            Caption = 'Injury Type';
            ToolTip = 'Specifies the classification of the injury (Acute, Chronic, Overuse).';
        }
        field(6; BodyRegion; Enum BodyRegion)
        {
            Caption = 'Body Region';
            ToolTip = 'Specifies the body region affected (Head, Torso, Upper Limb, Lower Limb).';
        }
        field(10; Severity; Enum "Injury Severity")
        {
            Caption = 'Severity';
            ToolTip = 'Specifies the severity level of the injury.';
        }
        field(11; RecoveryWeeksEstimate; Integer)
        {
            Caption = 'Recovery Weeks Estimate';
            ToolTip = 'Specifies the estimated recovery time in weeks (Minor=1-2, Moderate=3-6, Serious=8-26, Critical=26+).';
            MinValue = 0;
        }
        field(12; RecoveryStartDate; Date)
        {
            Caption = 'Recovery Start Date';
            ToolTip = 'Specifies the date recovery began.';
        }
        field(13; ExpectedReturnDate; Date)
        {
            Caption = 'Expected Return Date';
            ToolTip = 'Specifies the expected date of return to competition.';
        }
        field(14; ActualReturnDate; Date)
        {
            Caption = 'Actual Return Date';
            ToolTip = 'Specifies the actual date the fighter returned to competition.';
        }
        field(20; ArenaCode; Code[20])
        {
            Caption = 'Arena Code';
            ToolTip = 'Specifies the arena where the injury occurred.';
        }
        field(21; ArenaName; Text[100])
        {
            Caption = 'Arena Name';
            ToolTip = 'Specifies the name of the arena where the injury occurred.';
        }
        field(22; MatchRecordNo.; Code[20])
        {
            Caption = 'Match Record No.';
            ToolTip = 'Specifies the match record number from Tournament Brackets.';
        }
        field(23; MatchContext; Text[250])
        {
            Caption = 'Match Context';
            ToolTip = 'Specifies the context in which the injury occurred during the match.';
        }
        field(30; IsActive; Boolean)
        {
            Caption = 'Is Active';
            ToolTip = 'Specifies whether this injury is currently active (not fully recovered).';
        }
        field(31; PatternAlert; Boolean)
        {
            Caption = 'Pattern Alert';
            ToolTip = 'Specifies whether a cumulative injury pattern alert has been triggered.';
        }
        field(32; PatternAlertDescription; Text[250])
        {
            Caption = 'Pattern Alert Description';
            ToolTip = 'Specifies the description of the cumulative injury pattern alert.';
        }
        field(40; HealerName; Text[100])
        {
            Caption = 'Healer Name';
            ToolTip = 'Specifies the name of the healer who treated the injury.';
        }
        field(41; HealerNotes; Text[250])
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
        if "Body Region" = "Body Region"::" " then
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
