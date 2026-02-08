namespace Nubimancy.Tournament.Match;

using Nubimancy.Tournament.Arena;
using Nubimancy.Tournament.Qualification;
using Nubimancy.Tournament.Setup;
using Nubimancy.Exhibition.Event;
using Rini.Tournament.Integration;

codeunit 53020 MatchResultProcessor
{
    Caption = 'Match Result Processor';

    var
        TournamentSetup: Record "Tournament Setup";
        CulturalViolationQst: Label 'Technique ''%1'' may violate %2 honor code. Confirm or adjust?', Comment = '%1=Technique, %2=City name';
        MatchNotFoundErr: Label 'Match record %1 not found.', Comment = '%1=Entry No.';

    procedure RecordMatchResult(var MatchRecord: Record "Match Record")
    var
        EventHeader: Record "Event Header";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeRecordMatchResult(MatchRecord."Match No.", MatchRecord."Fighter A Contact No.", MatchRecord."Fighter B Contact No.", IsHandled);
        if IsHandled then
            exit;

        EventHeader.Get(MatchRecord."Event No.");

        MatchRecord."Arena Type" := EventHeader."Arena Type";
        MatchRecord."Arena Profile Code" := EventHeader."Arena Profile Code";

        DetermineWinner(MatchRecord);
        CalculateMatchPoints(MatchRecord);
        ValidateCulturalCompliance(MatchRecord);

        MatchRecord.Modify(true);

        UpdateBracketAdvancement(MatchRecord);
        UpdateQualificationPoints(MatchRecord);

        IntEvents.OnAfterRecordMatchResult(MatchRecord, MatchRecord."Result for Fighter A", MatchRecord."Result for Fighter B");
    end;

    local procedure DetermineWinner(var MatchRecord: Record "Match Record")
    begin
        case true of
            MatchRecord."Result for Fighter A" = "Match Result"::Win:
                MatchRecord."Winner Contact No." := MatchRecord."Fighter A Contact No.";
            MatchRecord."Result for Fighter B" = "Match Result"::Win:
                MatchRecord."Winner Contact No." := MatchRecord."Fighter B Contact No.";
            MatchRecord."Result for Fighter A" = "Match Result"::Draw:
                MatchRecord."Winner Contact No." := '';
            MatchRecord."Result for Fighter A" = "Match Result"::"No Contest":
                MatchRecord."Winner Contact No." := '';
            MatchRecord."Result for Fighter A" = "Match Result"::Disqualification:
                MatchRecord."Winner Contact No." := MatchRecord."Fighter B Contact No.";
            MatchRecord."Result for Fighter B" = "Match Result"::Disqualification:
                MatchRecord."Winner Contact No." := MatchRecord."Fighter A Contact No.";
        end;
    end;

    local procedure CalculateMatchPoints(var MatchRecord: Record "Match Record")
    var
        ArenaProfile: Record "Arena Profile";
        IntEvents: Codeunit IntegrationEvents;
        WinBasePoints: Decimal;
        LossBasePoints: Decimal;
        DrawBasePoints: Decimal;
        Weighting: Decimal;
        IsHandled: Boolean;
    begin
        TournamentSetup.GetRecordOnce();
        WinBasePoints := TournamentSetup."Win Base Points";
        LossBasePoints := TournamentSetup."Loss Base Points";
        DrawBasePoints := TournamentSetup."Draw Base Points";
        Weighting := 1.0;

        if ArenaProfile.Get(MatchRecord."Arena Profile Code") then
            Weighting := ArenaProfile."Difficulty Weighting";

        if Weighting = 0 then
            Weighting := 1.0;

        IntEvents.OnBeforeCalculateMatchPoints(MatchRecord."Match No.", MatchRecord."Result for Fighter A", MatchRecord."Points Awarded A", IsHandled);
        if not IsHandled then begin
            case MatchRecord."Result for Fighter A" of
                "Match Result"::Win:
                    MatchRecord."Points Awarded A" := WinBasePoints * Weighting;
                "Match Result"::Loss:
                    MatchRecord."Points Awarded A" := LossBasePoints * Weighting;
                "Match Result"::Draw:
                    MatchRecord."Points Awarded A" := DrawBasePoints * Weighting;
                "Match Result"::Disqualification:
                    MatchRecord."Points Awarded A" := 0;
                else
                    MatchRecord."Points Awarded A" := LossBasePoints * Weighting;
            end;
        end;
        IntEvents.OnAfterCalculateMatchPoints(MatchRecord."Match No.", MatchRecord."Result for Fighter A", MatchRecord."Points Awarded A");

        IntEvents.OnBeforeCalculateMatchPoints(MatchRecord."Match No.", MatchRecord."Result for Fighter B", MatchRecord."Points Awarded B", IsHandled);
        if not IsHandled then begin
            case MatchRecord."Result for Fighter B" of
                "Match Result"::Win:
                    MatchRecord."Points Awarded B" := WinBasePoints * Weighting;
                "Match Result"::Loss:
                    MatchRecord."Points Awarded B" := LossBasePoints * Weighting;
                "Match Result"::Draw:
                    MatchRecord."Points Awarded B" := DrawBasePoints * Weighting;
                "Match Result"::Disqualification:
                    MatchRecord."Points Awarded B" := 0;
                else
                    MatchRecord."Points Awarded B" := LossBasePoints * Weighting;
            end;
        end;
        IntEvents.OnAfterCalculateMatchPoints(MatchRecord."Match No.", MatchRecord."Result for Fighter B", MatchRecord."Points Awarded B");
    end;

    local procedure ValidateCulturalCompliance(var MatchRecord: Record "Match Record")
    var
        EventHeader: Record "Event Header";
        City: Record City;
    begin
        if not EventHeader.Get(MatchRecord."Event No.") then
            exit;

        if not City.Get(EventHeader."City Code") then
            exit;

        if City."Cultural Combat Rules" <> '' then
            if (MatchRecord."Techniques Used A" <> '') or (MatchRecord."Techniques Used B" <> '') then begin
                // Flag for review if cultural rules exist and techniques are recorded
                MatchRecord."Cultural Review Required" := true;
            end;
    end;

    local procedure UpdateBracketAdvancement(MatchRecord: Record "Match Record")
    var
        WinnerBracket: Record "Tournament Bracket";
        LoserBracket: Record "Tournament Bracket";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        if MatchRecord."Winner Contact No." = '' then
            exit;

        // Advance winner to next slot
        WinnerBracket.SetRange("Event No.", MatchRecord."Event No.");
        WinnerBracket.SetRange("Participant Contact No.", MatchRecord."Winner Contact No.");
        WinnerBracket.SetRange("Slot Status", WinnerBracket."Slot Status"::"In Progress");
        if WinnerBracket.FindFirst() then begin
            IntEvents.OnBeforeUpdateBracketAdvancement(WinnerBracket, MatchRecord."Winner Contact No.", IsHandled);
            if not IsHandled then begin
                WinnerBracket."Slot Status" := WinnerBracket."Slot Status"::Completed;
                WinnerBracket.Modify(true);

                // Create next round slot for winner if defined
                if WinnerBracket."Next Slot No." <> 0 then
                    AdvanceToSlot(MatchRecord."Event No.", WinnerBracket."Next Slot No.", MatchRecord."Winner Contact No.");
            end;
            IntEvents.OnAfterUpdateBracketAdvancement(WinnerBracket, MatchRecord."Winner Contact No.");
        end;

        // Route loser to losers bracket if double elimination
        LoserBracket.SetRange("Event No.", MatchRecord."Event No.");
        if MatchRecord."Winner Contact No." = MatchRecord."Fighter A Contact No." then
            LoserBracket.SetRange("Participant Contact No.", MatchRecord."Fighter B Contact No.")
        else
            LoserBracket.SetRange("Participant Contact No.", MatchRecord."Fighter A Contact No.");
        LoserBracket.SetRange("Slot Status", LoserBracket."Slot Status"::"In Progress");
        if LoserBracket.FindFirst() then begin
            if LoserBracket."Loser Next Slot No." <> 0 then begin
                LoserBracket."Slot Status" := LoserBracket."Slot Status"::Completed;
                LoserBracket.Modify(true);

                if MatchRecord."Winner Contact No." = MatchRecord."Fighter A Contact No." then
                    AdvanceToSlot(MatchRecord."Event No.", LoserBracket."Loser Next Slot No.", MatchRecord."Fighter B Contact No.")
                else
                    AdvanceToSlot(MatchRecord."Event No.", LoserBracket."Loser Next Slot No.", MatchRecord."Fighter A Contact No.");
            end else begin
                LoserBracket."Slot Status" := LoserBracket."Slot Status"::Eliminated;
                LoserBracket.Modify(true);
            end;
        end;
    end;

    local procedure AdvanceToSlot(EventNo: Code[20]; SlotNo: Integer; ContactNo: Code[20])
    var
        TournamentBracket: Record "Tournament Bracket";
    begin
        if TournamentBracket.Get(EventNo, SlotNo) then begin
            TournamentBracket."Participant Contact No." := ContactNo;
            TournamentBracket."Slot Status" := TournamentBracket."Slot Status"::Pending;
            TournamentBracket.Modify(true);
        end;
    end;

    local procedure UpdateQualificationPoints(MatchRecord: Record "Match Record")
    var
        QualPointLedger: Record "Qualification Point Ledger";
    begin
        if MatchRecord."Points Awarded A" <> 0 then begin
            QualPointLedger.Init();
            QualPointLedger."Fighter Contact No." := MatchRecord."Fighter A Contact No.";
            QualPointLedger."Event No." := MatchRecord."Event No.";
            QualPointLedger."Arena Type" := MatchRecord."Arena Type";
            QualPointLedger."Match Record Entry No." := MatchRecord."Entry No.";
            QualPointLedger."Base Points" := MatchRecord."Points Awarded A";
            QualPointLedger."Arena Weighting" := GetArenaWeighting(MatchRecord."Arena Profile Code");
            QualPointLedger."Weighted Points" := MatchRecord."Points Awarded A";
            QualPointLedger."Entry Date" := MatchRecord."Match Date";
            QualPointLedger.Insert(true);
        end;

        if MatchRecord."Points Awarded B" <> 0 then begin
            QualPointLedger.Init();
            QualPointLedger."Fighter Contact No." := MatchRecord."Fighter B Contact No.";
            QualPointLedger."Event No." := MatchRecord."Event No.";
            QualPointLedger."Arena Type" := MatchRecord."Arena Type";
            QualPointLedger."Match Record Entry No." := MatchRecord."Entry No.";
            QualPointLedger."Base Points" := MatchRecord."Points Awarded B";
            QualPointLedger."Arena Weighting" := GetArenaWeighting(MatchRecord."Arena Profile Code");
            QualPointLedger."Weighted Points" := MatchRecord."Points Awarded B";
            QualPointLedger."Entry Date" := MatchRecord."Match Date";
            QualPointLedger.Insert(true);
        end;
    end;

    local procedure GetArenaWeighting(ArenaProfileCode: Code[20]): Decimal
    var
        ArenaProfile: Record "Arena Profile";
    begin
        if ArenaProfile.Get(ArenaProfileCode) then
            if ArenaProfile."Difficulty Weighting" <> 0 then
                exit(ArenaProfile."Difficulty Weighting");
        exit(1.0);
    end;
}
