namespace Nubimancy.CoreFoundation.Lunar;

codeunit 80040 "Lunar Cycle Engine"
{
    /// Calculates the moon phase for a given date and moon type.
    /// Silvara has a 28-day cycle, Coprus has a 20-day cycle.
    /// Reference epoch: Jan 1, 2025 = New Moon for both moons.
    procedure CalculatePhase(TargetDate: Date; MoonType: Enum "Moon Type"): Enum "Cycle Phase"
    var
        CycleLength: Integer;
        DaysInCycle: Integer;
        PhaseIndex: Integer;
    begin
        CycleLength := GetCycleLength(MoonType);
        DaysInCycle := GetDaysIntoCycle(TargetDate, MoonType);

        // Divide cycle into 8 equal phases
        PhaseIndex := (DaysInCycle * 8) div CycleLength;
        if PhaseIndex > 7 then
            PhaseIndex := 7;

        exit("Cycle Phase".FromInteger(PhaseIndex));
    end;

    /// Returns the cycle length in days for the given moon.
    procedure GetCycleLength(MoonType: Enum "Moon Type"): Integer
    begin
        case MoonType of
            MoonType::Silvara:
                exit(28);
            MoonType::Coprus:
                exit(20);
        end;
    end;

    /// Returns the number of days into the current cycle for a given date.
    procedure GetDaysIntoCycle(TargetDate: Date; MoonType: Enum "Moon Type"): Integer
    var
        ReferenceDate: Date;
        CycleLength: Integer;
        DaysSinceRef: Integer;
    begin
        // Epoch: Jan 1, 2025 is New Moon for both moons
        ReferenceDate := 20250101D;
        CycleLength := GetCycleLength(MoonType);
        DaysSinceRef := TargetDate - ReferenceDate;

        // Handle dates before reference
        if DaysSinceRef < 0 then
            DaysSinceRef := CycleLength - ((-DaysSinceRef) mod CycleLength);

        exit(DaysSinceRef mod CycleLength);
    end;

    /// Calculates illumination percentage based on days into cycle.
    procedure CalculateIllumination(DaysIntoCycle: Integer; CycleLength: Integer): Decimal
    var
        PhaseProgress: Decimal;
    begin
        // Sinusoidal illumination: 0% at new, 100% at full, back to 0%
        PhaseProgress := DaysIntoCycle / CycleLength;
        exit(Round((1 - Cos(PhaseProgress * 2 * 3.14159265)) / 2 * 100, 0.1));
    end;

    local procedure Cos(X: Decimal): Decimal
    var
        MathHelper: Codeunit "Math";
    begin
        exit(MathHelper.Cos(X));
    end;

    /// Detects upcoming dual dark moon conjunctions within a given date range.
    /// A conjunction occurs when both moons are in New phase simultaneously.
    procedure DetectConjunctions(StartDate: Date; EndDate: Date; var TempLunarEvent: Record "Lunar Event" temporary)
    var
        CheckDate: Date;
        SilvaraDays: Integer;
        CoprusDays: Integer;
        EntryNo: Integer;
    begin
        TempLunarEvent.Reset();
        TempLunarEvent.DeleteAll();
        EntryNo := 1;

        CheckDate := StartDate;
        while CheckDate <= EndDate do begin
            SilvaraDays := GetDaysIntoCycle(CheckDate, "Moon Type"::Silvara);
            CoprusDays := GetDaysIntoCycle(CheckDate, "Moon Type"::Coprus);

            // Both moons within 2 days of new moon = conjunction
            if (SilvaraDays <= 2) or (SilvaraDays >= 26) then
                if (CoprusDays <= 2) or (CoprusDays >= 18) then begin
                    TempLunarEvent.Init();
                    TempLunarEvent."Entry No." := EntryNo;
                    TempLunarEvent."Event Date" := CheckDate;
                    TempLunarEvent."Event Type" := TempLunarEvent."Event Type"::DualNewMoon;
                    TempLunarEvent.Description := StrSubstNo('Dual dark moon conjunction on %1', CheckDate);
                    TempLunarEvent."Silvara Phase" := CalculatePhase(CheckDate, "Moon Type"::Silvara);
                    TempLunarEvent."Coprus Phase" := CalculatePhase(CheckDate, "Moon Type"::Coprus);
                    TempLunarEvent."Duration (Days)" := 3;
                    TempLunarEvent.Insert();
                    EntryNo += 1;
                    // Skip ahead to avoid duplicates for same conjunction window
                    CheckDate := CalcDate('<+3D>', CheckDate);
                end;

            CheckDate := CalcDate('<+1D>', CheckDate);
        end;
    end;
}
