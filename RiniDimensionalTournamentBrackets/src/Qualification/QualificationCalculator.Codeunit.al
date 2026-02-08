namespace Nubimancy.Tournament.Qualification;

using Nubimancy.Tournament.Arena;
using Nubimancy.Tournament.Setup;
using Rini.Tournament.Integration;

codeunit 53030 QualificationCalculator
{
    Caption = 'Qualification Calculator';

    var
        TournamentSetup: Record "Tournament Setup";

    procedure GetArenaWeighting(ArenaType: Enum "Arena Type"): Decimal
    begin
        TournamentSetup.GetRecordOnce();
        case ArenaType of
            "Arena Type"::Volcanic:
                exit(TournamentSetup."Volcanic Arena Weighting");
            "Arena Type"::Sea:
                exit(TournamentSetup."Sea Arena Weighting");
            "Arena Type"::Desert:
                exit(TournamentSetup."Desert Arena Weighting");
            "Arena Type"::Underground:
                exit(TournamentSetup."Underground Arena Weighting");
            "Arena Type"::Mountain:
                exit(TournamentSetup."Mountain Arena Weighting");
            else
                exit(TournamentSetup."Mountain Arena Weighting");
        end;
    end;

    procedure GetQualificationThreshold(): Decimal
    begin
        TournamentSetup.GetRecordOnce();
        exit(TournamentSetup."Peak Qualification Threshold");
    end;

    procedure GetPeakCapacity(): Integer
    begin
        TournamentSetup.GetRecordOnce();
        exit(TournamentSetup."Peak Bracket Capacity");
    end;

    procedure CalculateTotalPoints(FighterContactNo: Code[20]; SeasonCode: Code[20]): Decimal
    var
        QualPointLedger: Record "Qualification Point Ledger";
        IntEvents: Codeunit IntegrationEvents;
        TotalPoints: Decimal;
        Points: Decimal;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCalculateQualificationPoints(FighterContactNo, '', Points, IsHandled);
        if IsHandled then
            exit(Points);

        QualPointLedger.SetRange("Fighter Contact No.", FighterContactNo);
        QualPointLedger.SetRange("Season Code", SeasonCode);
        QualPointLedger.CalcSums("Weighted Points");
        Points := QualPointLedger."Weighted Points";

        IntEvents.OnAfterCalculateQualificationPoints(FighterContactNo, '', Points);
        exit(Points);
    end;

    procedure CalculatePointsByArena(FighterContactNo: Code[20]; SeasonCode: Code[20]; ArenaType: Enum "Arena Type"): Decimal
    var
        QualPointLedger: Record "Qualification Point Ledger";
    begin
        QualPointLedger.SetRange("Fighter Contact No.", FighterContactNo);
        QualPointLedger.SetRange("Season Code", SeasonCode);
        QualPointLedger.SetRange("Arena Type", ArenaType);
        QualPointLedger.CalcSums("Weighted Points");
        exit(QualPointLedger."Weighted Points");
    end;

    procedure DetermineQualificationStatus(FighterContactNo: Code[20]; SeasonCode: Code[20]): Enum "Qualification Status"
    var
        IntEvents: Codeunit IntegrationEvents;
        TotalPoints: Decimal;
        Status: Enum "Qualification Status";
        IsHandled: Boolean;
    begin
        TotalPoints := CalculateTotalPoints(FighterContactNo, SeasonCode);

        IntEvents.OnBeforeDetermineQualificationStatus(FighterContactNo, TotalPoints, Status, IsHandled);
        if IsHandled then
            exit(Status);

        TournamentSetup.GetRecordOnce();
        if TotalPoints = 0 then
            Status := "Qualification Status"::Unranked
        else if TotalPoints >= TournamentSetup."Peak Qualification Threshold" then
            Status := "Qualification Status"::Qualified
        else
            Status := "Qualification Status"::Qualifying;

        IntEvents.OnAfterDetermineQualificationStatus(FighterContactNo, TotalPoints, Status);
        exit(Status);
    end;

    procedure GetPointsNeededForQualification(FighterContactNo: Code[20]; SeasonCode: Code[20]): Decimal
    var
        TotalPoints: Decimal;
        Threshold: Decimal;
    begin
        TournamentSetup.GetRecordOnce();
        TotalPoints := CalculateTotalPoints(FighterContactNo, SeasonCode);
        Threshold := TournamentSetup."Peak Qualification Threshold";

        if TotalPoints >= Threshold then
            exit(0);

        exit(Threshold - TotalPoints);
    end;

    procedure GetQualifiedFighterCount(SeasonCode: Code[20]): Integer
    var
        QualPointLedger: Record "Qualification Point Ledger";
        FighterContactNo: Code[20];
        QualifiedCount: Integer;
    begin
        TournamentSetup.GetRecordOnce();
        QualPointLedger.SetRange("Season Code", SeasonCode);
        QualPointLedger.SetLoadFields("Fighter Contact No.");
        if QualPointLedger.FindSet() then
            repeat
                if QualPointLedger."Fighter Contact No." <> FighterContactNo then begin
                    FighterContactNo := QualPointLedger."Fighter Contact No.";
                    if CalculateTotalPoints(FighterContactNo, SeasonCode) >= TournamentSetup."Peak Qualification Threshold" then
                        QualifiedCount += 1;
                end;
            until QualPointLedger.Next() = 0;

        exit(QualifiedCount);
    end;

    procedure GetWildcardSlotsAvailable(SeasonCode: Code[20]): Integer
    var
        QualifiedCount: Integer;
        WildcardSlots: Integer;
    begin
        TournamentSetup.GetRecordOnce();
        QualifiedCount := GetQualifiedFighterCount(SeasonCode);
        WildcardSlots := TournamentSetup."Peak Bracket Capacity" - QualifiedCount;
        if WildcardSlots < 0 then
            WildcardSlots := 0;
        exit(WildcardSlots);
    end;
}
