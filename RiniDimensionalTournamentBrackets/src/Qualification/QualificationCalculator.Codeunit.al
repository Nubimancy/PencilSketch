namespace Nubimancy.Tournament.Qualification;

using Nubimancy.Tournament.Arena;
using Rini.Tournament.Integration;

codeunit 53030 QualificationCalculator
{
    Caption = 'Qualification Calculator';

    var
        // Arena difficulty weighting constants
        VolcanicWeighting: Decimal;
        SeaWeighting: Decimal;
        DesertWeighting: Decimal;
        UndergroundWeighting: Decimal;
        MountainWeighting: Decimal;
        // Qualification threshold
        PeakQualificationThreshold: Decimal;
        PeakCapacity: Integer;

    trigger OnRun()
    begin
        InitializeConstants();
    end;

    local procedure InitializeConstants()
    begin
        VolcanicWeighting := 1.5;
        SeaWeighting := 1.3;
        DesertWeighting := 1.2;
        UndergroundWeighting := 1.1;
        MountainWeighting := 1.0;
        PeakQualificationThreshold := 400;
        PeakCapacity := 16;
    end;

    procedure GetArenaWeighting(ArenaType: Enum "Arena Type"): Decimal
    begin
        InitializeConstants();
        case ArenaType of
            "Arena Type"::Volcanic:
                exit(VolcanicWeighting);
            "Arena Type"::Sea:
                exit(SeaWeighting);
            "Arena Type"::Desert:
                exit(DesertWeighting);
            "Arena Type"::Underground:
                exit(UndergroundWeighting);
            "Arena Type"::Mountain:
                exit(MountainWeighting);
            else
                exit(1.0);
        end;
    end;

    procedure GetQualificationThreshold(): Decimal
    begin
        InitializeConstants();
        exit(PeakQualificationThreshold);
    end;

    procedure GetPeakCapacity(): Integer
    begin
        InitializeConstants();
        exit(PeakCapacity);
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
        InitializeConstants();
        TotalPoints := CalculateTotalPoints(FighterContactNo, SeasonCode);

        IntEvents.OnBeforeDetermineQualificationStatus(FighterContactNo, TotalPoints, Status, IsHandled);
        if IsHandled then
            exit(Status);

        if TotalPoints = 0 then
            Status := "Qualification Status"::Unranked
        else if TotalPoints >= PeakQualificationThreshold then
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
        InitializeConstants();
        TotalPoints := CalculateTotalPoints(FighterContactNo, SeasonCode);
        Threshold := PeakQualificationThreshold;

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
        InitializeConstants();
        QualPointLedger.SetRange("Season Code", SeasonCode);
        QualPointLedger.SetLoadFields("Fighter Contact No.");
        if QualPointLedger.FindSet() then
            repeat
                if QualPointLedger."Fighter Contact No." <> FighterContactNo then begin
                    FighterContactNo := QualPointLedger."Fighter Contact No.";
                    if CalculateTotalPoints(FighterContactNo, SeasonCode) >= PeakQualificationThreshold then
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
        InitializeConstants();
        QualifiedCount := GetQualifiedFighterCount(SeasonCode);
        WildcardSlots := PeakCapacity - QualifiedCount;
        if WildcardSlots < 0 then
            WildcardSlots := 0;
        exit(WildcardSlots);
    end;
}
