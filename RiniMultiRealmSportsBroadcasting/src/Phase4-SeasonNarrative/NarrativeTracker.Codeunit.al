namespace Nubimancy.SportsBroadcasting.Narrative;

using Nubimancy.SportsBroadcasting.Enums;
using Nubimancy.SportsBroadcasting.Communication;

codeunit 55303 "Narrative Tracker"
{
    /// Detects rivalries based on match history: 3+ matchups, close scores, high engagement.
    procedure DetectRivalries()
    var
        Narrative: Record "Season Narrative";
        FanMetric: Record "Fan Engagement Metric";
    begin
        // Check existing narratives for engagement threshold updates
        Narrative.SetRange("Narrative Type", "Narrative Type"::Rivalry);
        Narrative.SetRange(Active, true);
        if Narrative.FindSet() then
            repeat
                UpdateRivalryEngagement(Narrative);
            until Narrative.Next() = 0;
    end;

    /// Creates a new rivalry narrative between two fighters.
    procedure CreateRivalry(
        Fighter1ContactNo: Code[20]; Fighter1Name: Text[100];
        Fighter2ContactNo: Code[20]; Fighter2Name: Text[100];
        MatchCount: Integer; Fighter1Wins: Integer; Fighter2Wins: Integer;
        AvgScoreDiff: Decimal; EngagementPct: Decimal;
        Tags: Text[250])
    var
        Narrative: Record "Season Narrative";
    begin
        Narrative.Init();
        Narrative."Entry No." := 0;
        Narrative."Narrative Title" := StrSubstNo('%1 vs. %2', Fighter1Name, Fighter2Name);
        Narrative."Narrative Type" := "Narrative Type"::Rivalry;
        Narrative.Description := StrSubstNo(
            'Rivalry between %1 and %2. %3 matches, record %4-%5, avg score diff %6.',
            Fighter1Name, Fighter2Name, MatchCount, Fighter1Wins, Fighter2Wins, AvgScoreDiff);
        Narrative."Fighter 1 Contact No." := Fighter1ContactNo;
        Narrative."Fighter 1 Name" := Fighter1Name;
        Narrative."Fighter 2 Contact No." := Fighter2ContactNo;
        Narrative."Fighter 2 Name" := Fighter2Name;
        Narrative."Match Count" := MatchCount;
        Narrative."Fighter 1 Wins" := Fighter1Wins;
        Narrative."Fighter 2 Wins" := Fighter2Wins;
        Narrative."Avg Score Differential" := AvgScoreDiff;
        Narrative."Fan Engagement Pct" := EngagementPct;
        Narrative."Storyline Tags" := Tags;
        Narrative.Active := true;
        Narrative.Insert(true);
    end;

    /// Creates a career milestone narrative entry.
    procedure CreateCareerMilestone(FighterContactNo: Code[20]; FighterName: Text[100]; MilestoneDescription: Text[2048]; Tags: Text[250])
    var
        Narrative: Record "Season Narrative";
    begin
        Narrative.Init();
        Narrative."Entry No." := 0;
        Narrative."Narrative Title" := StrSubstNo('%1 - Career Milestone', FighterName);
        Narrative."Narrative Type" := "Narrative Type"::"Career Milestone";
        Narrative.Description := MilestoneDescription;
        Narrative."Fighter 1 Contact No." := FighterContactNo;
        Narrative."Fighter 1 Name" := FighterName;
        Narrative."Storyline Tags" := Tags;
        Narrative.Active := true;
        Narrative.Insert(true);
    end;

    /// Generates a broadcast message from a narrative event.
    procedure GenerateBroadcastFromNarrative(Narrative: Record "Season Narrative"; SourceCityCode: Code[20])
    var
        BroadcastMessage: Record "Broadcast Message";
        BroadcastEngine: Codeunit "Broadcast Distribution Engine";
    begin
        BroadcastMessage.Init();
        BroadcastMessage."Entry No." := 0;
        BroadcastMessage."Message Subject" := CopyStr(Narrative."Narrative Title", 1, 100);
        BroadcastMessage."Message Body" := Narrative.Description;
        BroadcastMessage."Source City Code" := SourceCityCode;
        BroadcastMessage."Event No." := Narrative."Event No.";
        BroadcastMessage."Broadcast Channel" := "Broadcast Channel"::"Scroll Network";
        BroadcastMessage.Insert(true);

        BroadcastEngine.DistributeMessage(BroadcastMessage);
    end;

    /// Updates the engagement metrics for an active rivalry narrative.
    local procedure UpdateRivalryEngagement(var Narrative: Record "Season Narrative")
    var
        FanMetric: Record "Fan Engagement Metric";
        TotalEngagement: Decimal;
        MetricCount: Integer;
    begin
        FanMetric.SetRange("Narrative Entry No.", Narrative."Entry No.");
        if FanMetric.FindSet() then begin
            repeat
                TotalEngagement += FanMetric."Engagement Pct of Baseline";
                MetricCount += 1;
            until FanMetric.Next() = 0;
            if MetricCount > 0 then begin
                Narrative."Fan Engagement Pct" := TotalEngagement / MetricCount;
                Narrative.Modify(true);
            end;
        end;
    end;

    /// Checks if a matchup qualifies as a rivalry.
    /// Thresholds: 3+ matchups, avg score diff < 10, engagement > 150% baseline.
    procedure IsRivalry(MatchCount: Integer; AvgScoreDiff: Decimal; EngagementPct: Decimal): Boolean
    begin
        exit((MatchCount >= 3) and (AvgScoreDiff < 10) and (EngagementPct > 150));
    end;
}
