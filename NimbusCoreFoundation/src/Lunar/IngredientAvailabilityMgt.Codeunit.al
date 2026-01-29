namespace Nubimancy.CoreFoundation.Lunar;

codeunit 80042 "Ingredient Availability Mgt"
{
    /// Updates availability status for all lunar-dependent ingredients based on current moon phases.
    procedure UpdateAvailabilityStatus()
    var
        IngredientAvailability: Record "Ingredient Availability";
        LunarCycleEngine: Codeunit "Lunar Cycle Engine";
        CurrentPhase: Enum "Cycle Phase";
    begin
        if IngredientAvailability.FindSet(true) then
            repeat
                CurrentPhase := LunarCycleEngine.CalculatePhase(Today(), IngredientAvailability."Required Moon Type");
                UpdateSingleIngredient(IngredientAvailability, CurrentPhase, LunarCycleEngine);
                IngredientAvailability.Modify();
            until IngredientAvailability.Next() = 0;
    end;

    local procedure UpdateSingleIngredient(var IngredientAvailability: Record "Ingredient Availability"; CurrentPhase: Enum "Cycle Phase"; var LunarCycleEngine: Codeunit "Lunar Cycle Engine")
    begin
        if CurrentPhase = IngredientAvailability."Required Phase" then
            IngredientAvailability."Availability Status" := IngredientAvailability."Availability Status"::Optimal
        else
            if IsAdjacentPhase(CurrentPhase, IngredientAvailability."Required Phase") then
                IngredientAvailability."Availability Status" := IngredientAvailability."Availability Status"::Available
            else
                IngredientAvailability."Availability Status" := IngredientAvailability."Availability Status"::Unavailable;

        IngredientAvailability."Next Available Date" := CalculateNextAvailableDate(
            IngredientAvailability."Required Moon Type",
            IngredientAvailability."Required Phase",
            LunarCycleEngine);
    end;

    local procedure IsAdjacentPhase(Current: Enum "Cycle Phase"; Required: Enum "Cycle Phase"): Boolean
    var
        CurrentOrd: Integer;
        RequiredOrd: Integer;
        Diff: Integer;
    begin
        CurrentOrd := Current.AsInteger();
        RequiredOrd := Required.AsInteger();
        Diff := Abs(CurrentOrd - RequiredOrd);
        // Phases wrap around (0-7), so check both directions
        exit((Diff = 1) or (Diff = 7));
    end;

    local procedure CalculateNextAvailableDate(MoonType: Enum "Moon Type"; RequiredPhase: Enum "Cycle Phase"; var LunarCycleEngine: Codeunit "Lunar Cycle Engine"): Date
    var
        CheckDate: Date;
        MaxDays: Integer;
    begin
        CheckDate := Today();
        MaxDays := LunarCycleEngine.GetCycleLength(MoonType) + 1;

        // Search forward up to one full cycle
        while MaxDays > 0 do begin
            if LunarCycleEngine.CalculatePhase(CheckDate, MoonType) = RequiredPhase then
                exit(CheckDate);
            CheckDate := CalcDate('<+1D>', CheckDate);
            MaxDays -= 1;
        end;

        exit(0D);
    end;
}
