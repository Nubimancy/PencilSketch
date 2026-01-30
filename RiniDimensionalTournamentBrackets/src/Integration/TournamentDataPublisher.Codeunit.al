namespace Nubimancy.Tournament.Integration;

using Nubimancy.Tournament.Match;
using Nubimancy.Tournament.Qualification;
using Nubimancy.Tournament.Arena;

/// <summary>
/// Publishes tournament data events for consumption by other PTEs:
/// - Fighter Progression Analytics PTE (54,000-54,799): match results, qualification points, career milestones
/// - Multi-Realm Sports Broadcasting PTE (55,000-55,799): bracket updates, qualification announcements, match schedules
/// </summary>
codeunit 53040 "Tournament Data Publisher"
{
    Caption = 'Tournament Data Publisher';

    // Events for Fighter Progression Analytics PTE (54,000-54,799)

    /// <summary>
    /// Raised after a match result is recorded, providing performance data for fighter analytics.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterMatchResultRecorded(MatchRecord: Record "Match Record")
    begin
    end;

    /// <summary>
    /// Raised after qualification points are updated for a fighter.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterQualificationPointsUpdated(FighterContactNo: Code[20]; SeasonCode: Code[20]; TotalWeightedPoints: Decimal; QualificationStatus: Enum "Qualification Status")
    begin
    end;

    /// <summary>
    /// Raised when a fighter qualifies for The Peak championship.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnFighterQualifiedForPeak(FighterContactNo: Code[20]; SeasonCode: Code[20]; TotalPoints: Decimal)
    begin
    end;

    // Events for Multi-Realm Sports Broadcasting PTE (55,000-55,799)

    /// <summary>
    /// Raised after a bracket is generated or updated, for broadcast content.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterBracketUpdated(EventNo: Code[20]; RoundNo: Integer)
    begin
    end;

    /// <summary>
    /// Raised when a match is scheduled, for broadcast scheduling coordination.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnMatchScheduled(EventNo: Code[20]; MatchDate: Date; ArenaType: Enum "Arena Type"; ArenaProfileCode: Code[20])
    begin
    end;

    /// <summary>
    /// Raised when match is delayed or relocated due to environmental conditions.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnMatchDelayedOrRelocated(EventNo: Code[20]; Reason: Text; NewArenaProfileCode: Code[20])
    begin
    end;

    /// <summary>
    /// Raised when qualification standings change significantly (fighter qualifies, wildcard issued).
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnQualificationAnnouncementReady(SeasonCode: Code[20]; AnnouncementType: Text; FighterContactNo: Code[20])
    begin
    end;

    // Publisher methods that raise events

    procedure PublishMatchResult(MatchRecord: Record "Match Record")
    begin
        OnAfterMatchResultRecorded(MatchRecord);
    end;

    procedure PublishBracketUpdate(EventNo: Code[20]; RoundNo: Integer)
    begin
        OnAfterBracketUpdated(EventNo, RoundNo);
    end;

    procedure PublishQualificationUpdate(FighterContactNo: Code[20]; SeasonCode: Code[20])
    var
        QualCalc: Codeunit "Qualification Calculator";
        TotalPoints: Decimal;
        Status: Enum "Qualification Status";
    begin
        TotalPoints := QualCalc.CalculateTotalPoints(FighterContactNo, SeasonCode);
        Status := QualCalc.DetermineQualificationStatus(FighterContactNo, SeasonCode);

        OnAfterQualificationPointsUpdated(FighterContactNo, SeasonCode, TotalPoints, Status);

        if Status = "Qualification Status"::Qualified then begin
            OnFighterQualifiedForPeak(FighterContactNo, SeasonCode, TotalPoints);
            OnQualificationAnnouncementReady(SeasonCode, 'Qualification', FighterContactNo);
        end;
    end;

    procedure PublishMatchSchedule(EventNo: Code[20]; MatchDate: Date; ArenaType: Enum "Arena Type"; ArenaProfileCode: Code[20])
    begin
        OnMatchScheduled(EventNo, MatchDate, ArenaType, ArenaProfileCode);
    end;

    procedure PublishMatchDelay(EventNo: Code[20]; Reason: Text; NewArenaProfileCode: Code[20])
    begin
        OnMatchDelayedOrRelocated(EventNo, Reason, NewArenaProfileCode);
    end;
}
