namespace Nubimancy.ArcaneScroll.ScrollOrder;

using Nubimancy.MysticalRoute.Squad;

/// <summary>
/// Assigns the nearest active CaravanSquad to a scroll delivery order by scoring
/// all active squads based on their base location's proximity to the order's origin realm.
///
/// Proximity scoring algorithm:
///   For each active CaravanSquad, a score is computed by comparing the squad's
///   BaseLocationCode against the ScrollOrder.SourceRealm text.
///   - Score = 0  when the base location code appears within the source realm string
///             (interpreted as the squad being in or adjacent to the origin realm).
///   - Score > 0  otherwise, computed as the character-level edit distance between
///             BaseLocationCode (padded/trimmed to 10 chars) and the first 10 chars
///             of the source realm. Lower scores indicate closer proximity.
///
/// The squad with the lowest score is selected and stamped on the scroll order.
/// All evaluated squads are written to SquadRoutingLog for traceability.
///
/// Fire OnBeforeCalculateProximityScore to replace or augment the scoring logic
/// with a geographic distance engine once coordinate data is available.
/// </summary>
codeunit 51007 SquadProximityRouter
{
    ApplicationArea = 'Nubimancy-Logistics';

    var
        NoActiveSquadsErr: Label 'No active caravan squads are available to assign to scroll order %1. Create or activate at least one squad before routing.', Comment = '%1 = Scroll Order Entry No.';
        AlreadyAssignedMsg: Label 'Scroll order %1 already has an assigned squad (%2). Re-routing will overwrite the previous assignment.', Comment = '%1 = Entry No., %2 = Squad No.';

    /// <summary>
    /// Routes a scroll order to the nearest active CaravanSquad.
    /// Writes a SquadRoutingLog row for every squad evaluated.
    /// Raises an error if no active squads exist.
    /// </summary>
    procedure RouteOrder(var ScrollOrder: Record "Scroll Order")
    var
        CaravanSquad: Record CaravanSquad;
        BestSquadNo: Code[20];
        BestSquadName: Text[100];
        BestScore: Decimal;
        Score: Decimal;
        FirstSquad: Boolean;
        IsHandled: Boolean;
    begin
        if ScrollOrder.PTEAssignedSquadNo <> '' then begin
            // Warn but continue — re-routing is permitted
            Message(AlreadyAssignedMsg, ScrollOrder.EntryNo, ScrollOrder.PTEAssignedSquadNo);
            ClearPreviousAssignmentLogs(ScrollOrder.EntryNo);
        end;

        CaravanSquad.SetRange(Active, true);
        if CaravanSquad.IsEmpty() then
            Error(NoActiveSquadsErr, ScrollOrder.EntryNo);

        FirstSquad := true;
        BestScore := 0;
        BestSquadNo := '';
        BestSquadName := '';

        if CaravanSquad.FindSet() then
            repeat
                Score := 0;
                IsHandled := false;
                OnBeforeCalculateProximityScore(ScrollOrder.SourceRealm, CaravanSquad, Score, IsHandled);
                if not IsHandled then
                    Score := CalculateProximityScore(ScrollOrder.SourceRealm, CaravanSquad.BaseLocationCode);

                WriteRoutingLogEntry(ScrollOrder.EntryNo, CaravanSquad, ScrollOrder.SourceRealm, Score, false);

                if FirstSquad or (Score < BestScore) then begin
                    BestScore := Score;
                    BestSquadNo := CaravanSquad.SquadNo;
                    BestSquadName := CaravanSquad.SquadName;
                    FirstSquad := false;
                end;
            until CaravanSquad.Next() = 0;

        MarkAssignedInLog(ScrollOrder.EntryNo, BestSquadNo);
        StampOrderAssignment(ScrollOrder, BestSquadNo, BestSquadName, BestScore);
    end;

    /// <summary>
    /// Computes the proximity score between the order origin realm and a squad base location.
    /// Score = 0 if the location code appears anywhere in the realm string (case-insensitive).
    /// Otherwise, score = edit distance between BaseLocationCode (first 10 chars) and the
    /// first 10 chars of the source realm, normalised to a 0..10 scale.
    /// Lower scores = closer proximity.
    /// </summary>
    local procedure CalculateProximityScore(SourceRealm: Text[100]; BaseLocationCode: Code[10]): Decimal
    var
        RealmUpper: Text[100];
        LocationUpper: Text[10];
        EditDist: Integer;
    begin
        if (SourceRealm = '') or (BaseLocationCode = '') then
            exit(10);  // Unknown location gets worst possible score

        RealmUpper := UpperCase(SourceRealm);
        LocationUpper := UpperCase(BaseLocationCode);

        // Exact match within realm string — squad is based in or adjacent to the origin
        if StrPos(RealmUpper, LocationUpper) > 0 then
            exit(0);

        // Character edit distance on first 10 chars as a proximity proxy
        EditDist := ComputeEditDistance(
            CopyStr(RealmUpper, 1, 10),
            CopyStr(LocationUpper, 1, 10));
        exit(EditDist);
    end;

    /// <summary>
    /// Computes the Levenshtein edit distance between two strings of up to 10 characters.
    /// Used as a proxy for geographic proximity when no coordinate data is available.
    /// Subscribe to OnBeforeCalculateProximityScore to replace with a real distance engine.
    /// </summary>
    local procedure ComputeEditDistance(StringA: Text[10]; StringB: Text[10]): Integer
    var
        LenA: Integer;
        LenB: Integer;
        RowPrev: array[11] of Integer;
        RowCurr: array[11] of Integer;
        i: Integer;
        j: Integer;
        Cost: Integer;
    begin
        LenA := StrLen(StringA);
        LenB := StrLen(StringB);

        // Initialise first row
        for j := 0 to LenB do
            RowPrev[j + 1] := j;

        for i := 1 to LenA do begin
            RowCurr[1] := i;
            for j := 1 to LenB do begin
                if CopyStr(StringA, i, 1) = CopyStr(StringB, j, 1) then
                    Cost := 0
                else
                    Cost := 1;

                RowCurr[j + 1] := MinInt(
                    MinInt(RowCurr[j] + 1, RowPrev[j + 1] + 1),
                    RowPrev[j] + Cost);
            end;
            // Swap rows
            for j := 0 to LenB do
                RowPrev[j + 1] := RowCurr[j + 1];
        end;

        exit(RowPrev[LenB + 1]);
    end;

    /// <summary>Returns the smaller of two integers.</summary>
    local procedure MinInt(A: Integer; B: Integer): Integer
    begin
        if A <= B then
            exit(A);
        exit(B);
    end;

    /// <summary>
    /// Writes one SquadRoutingLog entry for the evaluated squad.
    /// Assigned is initially false; MarkAssignedInLog sets the winner's row to true.
    /// </summary>
    local procedure WriteRoutingLogEntry(
        ScrollOrderEntryNo: Integer;
        CaravanSquad: Record CaravanSquad;
        OrderOriginRealm: Text[100];
        ProximityScore: Decimal;
        Assigned: Boolean)
    var
        SquadRoutingLog: Record SquadRoutingLog;
    begin
        SquadRoutingLog.Init();
        SquadRoutingLog.ScrollOrderEntryNo := ScrollOrderEntryNo;
        SquadRoutingLog.EvaluatedSquadNo := CaravanSquad.SquadNo;
        SquadRoutingLog.EvaluatedSquadName := CaravanSquad.SquadName;
        SquadRoutingLog.SquadBaseLocationCode := CaravanSquad.BaseLocationCode;
        SquadRoutingLog.OrderOriginRealm := CopyStr(OrderOriginRealm, 1, MaxStrLen(SquadRoutingLog.OrderOriginRealm));
        SquadRoutingLog.ProximityScore := ProximityScore;
        SquadRoutingLog.Assigned := Assigned;
        SquadRoutingLog.RoutingDateTime := CurrentDateTime();
        SquadRoutingLog.RoutedByUserID := CopyStr(UserId(), 1, MaxStrLen(SquadRoutingLog.RoutedByUserID));
        SquadRoutingLog.Insert(true);
    end;

    /// <summary>
    /// Finds the winning squad's log entry and sets Assigned = true.
    /// </summary>
    local procedure MarkAssignedInLog(ScrollOrderEntryNo: Integer; WinnerSquadNo: Code[20])
    var
        SquadRoutingLog: Record SquadRoutingLog;
    begin
        SquadRoutingLog.SetRange(ScrollOrderEntryNo, ScrollOrderEntryNo);
        SquadRoutingLog.SetRange(EvaluatedSquadNo, WinnerSquadNo);
        if SquadRoutingLog.FindFirst() then begin
            SquadRoutingLog.Assigned := true;
            SquadRoutingLog.Modify(true);
        end;
    end;

    /// <summary>
    /// Removes previous routing log rows for the order before re-routing.
    /// Keeps the log clean when an order is re-routed.
    /// </summary>
    local procedure ClearPreviousAssignmentLogs(ScrollOrderEntryNo: Integer)
    var
        SquadRoutingLog: Record SquadRoutingLog;
    begin
        SquadRoutingLog.SetRange(ScrollOrderEntryNo, ScrollOrderEntryNo);
        SquadRoutingLog.DeleteAll(true);
    end;

    /// <summary>
    /// Stamps the assignment result onto the scroll order record.
    /// </summary>
    local procedure StampOrderAssignment(
        var ScrollOrder: Record "Scroll Order";
        AssignedSquadNo: Code[20];
        AssignedSquadName: Text[100];
        RoutingScore: Decimal)
    begin
        ScrollOrder.PTEAssignedSquadNo := AssignedSquadNo;
        ScrollOrder.PTEAssignedSquadName := AssignedSquadName;
        ScrollOrder.PTERoutingScore := RoutingScore;
        ScrollOrder.PTERoutingDateTime := CurrentDateTime();
        ScrollOrder.Modify(true);
    end;

    // ================================================================================================
    // INTEGRATION EVENT
    // ================================================================================================

    /// <summary>
    /// Raised before the default proximity score is calculated for a squad.
    /// Subscribe to this event to replace the built-in edit-distance algorithm with
    /// a geographic distance engine once location coordinate data is available.
    ///
    /// Parameters:
    ///   SourceRealm  — The scroll order's origin realm text.
    ///   CaravanSquad — The squad being evaluated (read-only).
    ///   Score        — Set this to the computed proximity score (lower = closer).
    ///   IsHandled    — Set to true to bypass the default algorithm.
    /// </summary>
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalculateProximityScore(
        SourceRealm: Text[100];
        CaravanSquad: Record CaravanSquad;
        var Score: Decimal;
        var IsHandled: Boolean)
    begin
    end;
}
