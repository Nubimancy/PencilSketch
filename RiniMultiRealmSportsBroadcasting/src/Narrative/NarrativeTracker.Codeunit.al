namespace Nubimancy.SportsBroadcasting.Narrative;

codeunit 55030 NarrativeTracker
{
    /// <summary>
    /// Detects and surfaces emerging rivalries from match data.
    /// Analyzes match history for repeated matchups, close scores, and fan engagement.
    /// </summary>

    procedure DetectRivalries()
    var
        SeasonNarrative: Record "Season Narrative";
    begin
        // Analyze match data for rivalry patterns
        // Criteria: 3+ matchups, average score differential < 10 points, fan engagement > 150% baseline
        // This would integrate with Tournament Brackets PTE match data
    end;

    procedure AnalyzeMatchForNarratives(MatchNo: Code[20])
    var
        Fighter1Code: Code[20];
        Fighter2Code: Code[20];
        RivalryExists: Boolean;
    begin
        // Integration point: Get match details from Tournament Brackets PTE
        // Check if this match contributes to existing narratives or creates new ones

        // Example: Check for rivalry
        RivalryExists := CheckRivalryPattern(Fighter1Code, Fighter2Code);
        if RivalryExists then
            UpdateRivalryNarrative(Fighter1Code, Fighter2Code, MatchNo);
    end;

    local procedure CheckRivalryPattern(Fighter1Code: Code[20]; Fighter2Code: Code[20]): Boolean
    var
        BroadcastingSetup: Record BroadcastingSetup;
        MatchCount: Integer;
        AvgScoreDiff: Decimal;
        FanEngagement: Decimal;
    begin
        BroadcastingSetup.GetRecordOnce();

        // Integration point: Query match history from Tournament Brackets PTE
        // Get match count between these fighters
        MatchCount := GetMatchupCount(Fighter1Code, Fighter2Code);

        if MatchCount < BroadcastingSetup.MinRivalryMatchups then
            exit(false);

        // Get average score differential
        AvgScoreDiff := GetAverageScoreDifferential(Fighter1Code, Fighter2Code);

        if AvgScoreDiff > BroadcastingSetup.MaxRivalryScoreDiff then
            exit(false);

        // Get fan engagement metric
        FanEngagement := GetMatchupFanEngagement(Fighter1Code, Fighter2Code);

        if FanEngagement < BroadcastingSetup.MinRivalryEngagementPct then
            exit(false);

        exit(true);
    end;

    local procedure GetMatchupCount(Fighter1Code: Code[20]; Fighter2Code: Code[20]): Integer
    begin
        // Integration point: Count matches between these fighters
        exit(0); // Placeholder
    end;

    local procedure GetAverageScoreDifferential(Fighter1Code: Code[20]; Fighter2Code: Code[20]): Decimal
    begin
        // Integration point: Calculate average score differential
        exit(0); // Placeholder
    end;

    local procedure GetMatchupFanEngagement(Fighter1Code: Code[20]; Fighter2Code: Code[20]): Decimal
    var
        FanEngagementMetric: Record "Fan Engagement Metric";
        TotalEngagement: Decimal;
        RecordCount: Integer;
    begin
        // Calculate average fan engagement for matches between these fighters
        FanEngagementMetric.SetRange("Fighter Code", Fighter1Code);
        FanEngagementMetric.SetLoadFields("Engagement Percentage");
        if FanEngagementMetric.FindSet() then begin
            repeat
                TotalEngagement += FanEngagementMetric."Engagement Percentage";
                RecordCount += 1;
            until FanEngagementMetric.Next() = 0;
        end;

        if RecordCount > 0 then
            exit(TotalEngagement / RecordCount);

        exit(100); // Default baseline
    end;

    local procedure UpdateRivalryNarrative(Fighter1Code: Code[20]; Fighter2Code: Code[20]; MatchNo: Code[20])
    var
        SeasonNarrative: Record "Season Narrative";
        NarrativeCode: Code[20];
    begin
        // Check if rivalry narrative already exists
        NarrativeCode := FindExistingRivalryNarrative(Fighter1Code, Fighter2Code);

        if NarrativeCode = '' then
            CreateRivalryNarrative(Fighter1Code, Fighter2Code, MatchNo)
        else begin
            SeasonNarrative.Get(NarrativeCode);
            SeasonNarrative."Match Count" += 1;
            SeasonNarrative."Last Update Date" := Today();
            SeasonNarrative.Modify();
        end;
    end;

    local procedure FindExistingRivalryNarrative(Fighter1Code: Code[20]; Fighter2Code: Code[20]): Code[20]
    var
        SeasonNarrative: Record "Season Narrative";
    begin
        SeasonNarrative.SetRange("Narrative Type", SeasonNarrative."Narrative Type"::Rivalry);
        SeasonNarrative.SetFilter("Primary Fighter Code", '%1|%2', Fighter1Code, Fighter2Code);
        SeasonNarrative.SetFilter("Secondary Fighter Code", '%1|%2', Fighter1Code, Fighter2Code);
        SeasonNarrative.SetRange(Status, SeasonNarrative.Status::Active);
        if SeasonNarrative.FindFirst() then
            exit(SeasonNarrative."Narrative Code");

        exit('');
    end;

    local procedure CreateRivalryNarrative(Fighter1Code: Code[20]; Fighter2Code: Code[20]; MatchNo: Code[20])
    var
        BroadcastingSetup: Record BroadcastingSetup;
        SeasonNarrative: Record "Season Narrative";
        NarrativeCode: Code[20];
    begin
        BroadcastingSetup.GetRecordOnce();
        NarrativeCode := GetNextNarrativeCode();

        SeasonNarrative.Init();
        SeasonNarrative."Narrative Code" := NarrativeCode;
        SeasonNarrative."Narrative Type" := SeasonNarrative."Narrative Type"::Rivalry;
        SeasonNarrative.Title := StrSubstNo('%1 vs %2 Rivalry', Fighter1Code, Fighter2Code);
        SeasonNarrative."Primary Fighter Code" := Fighter1Code;
        SeasonNarrative."Secondary Fighter Code" := Fighter2Code;
        SeasonNarrative."Match Count" := 1;
        SeasonNarrative.Status := SeasonNarrative.Status::Active;
        SeasonNarrative."Start Date" := Today();
        SeasonNarrative."Promotional Priority" := BroadcastingSetup.DefaultRivalryPriority;
        SeasonNarrative.Insert();
    end;

    local procedure GetNextNarrativeCode(): Code[20]
    var
        SeasonNarrative: Record "Season Narrative";
        NewNo: Integer;
    begin
        if SeasonNarrative.FindLast() then begin
            if Evaluate(NewNo, CopyStr(SeasonNarrative."Narrative Code", 3)) then
                exit('SN' + Format(NewNo + 1, 0, '<Integer,6><Filler Character,0>'));
        end;
        exit('SN000001');
    end;

    procedure ProcessCareerMilestone(FighterCode: Code[20]; MilestoneType: Text; Context: Text)
    var
        BroadcastingSetup: Record BroadcastingSetup;
        SeasonNarrative: Record "Season Narrative";
        NarrativeCode: Code[20];
        NarrativeTypeValue: Enum "Narrative Type";
    begin
        BroadcastingSetup.GetRecordOnce();

        // Create narrative based on milestone type
        case MilestoneType of
            'FIRST_PEAK_QUALIFICATION':
                NarrativeTypeValue := NarrativeTypeValue::"Underdog Story";
            'COMEBACK_AFTER_INJURY':
                NarrativeTypeValue := NarrativeTypeValue::"Comeback Journey";
            'VETERAN_FINAL_SEASON':
                NarrativeTypeValue := NarrativeTypeValue::"Veteran Legacy";
            'ROOKIE_BREAKTHROUGH':
                NarrativeTypeValue := NarrativeTypeValue::"Rising Star";
            else
                exit;
        end;

        NarrativeCode := GetNextNarrativeCode();

        SeasonNarrative.Init();
        SeasonNarrative."Narrative Code" := NarrativeCode;
        SeasonNarrative."Narrative Type" := NarrativeTypeValue;
        SeasonNarrative."Primary Fighter Code" := FighterCode;
        SeasonNarrative.Description := CopyStr(Context, 1, MaxStrLen(SeasonNarrative.Description));
        SeasonNarrative.Status := SeasonNarrative.Status::Active;
        SeasonNarrative."Start Date" := Today();
        SeasonNarrative."Promotional Priority" := BroadcastingSetup.DefaultMilestonePriority;
        SeasonNarrative.Insert();
    end;

    procedure UpdateFanEngagement(NarrativeCode: Code[20])
    var
        BroadcastingSetup: Record BroadcastingSetup;
        SeasonNarrative: Record "Season Narrative";
        FanEngagementMetric: Record "Fan Engagement Metric";
        TotalEngagement: Decimal;
        RecordCount: Integer;
    begin
        if not SeasonNarrative.Get(NarrativeCode) then
            exit;

        BroadcastingSetup.GetRecordOnce();

        FanEngagementMetric.SetRange("Narrative Code", NarrativeCode);
        FanEngagementMetric.SetLoadFields("Trending Score");
        if FanEngagementMetric.FindSet() then begin
            repeat
                TotalEngagement += FanEngagementMetric."Trending Score";
                RecordCount += 1;
            until FanEngagementMetric.Next() = 0;
        end;

        if RecordCount > 0 then begin
            SeasonNarrative."Fan Engagement Score" := TotalEngagement / RecordCount;
            SeasonNarrative.Trending := SeasonNarrative."Fan Engagement Score" > BroadcastingSetup.PeakTrendingThreshold;
            SeasonNarrative.Modify();
        end;
    end;

    procedure GeneratePromotionalContent(NarrativeCode: Code[20]): Text
    var
        SeasonNarrative: Record "Season Narrative";
        Content: Text;
    begin
        if not SeasonNarrative.Get(NarrativeCode) then
            exit('');

        case SeasonNarrative."Narrative Type" of
            SeasonNarrative."Narrative Type"::Rivalry:
                Content := StrSubstNo('The rivalry continues! %1 faces %2 in an epic rematch. Historical record: %3. Don''t miss this clash!',
                    SeasonNarrative."Primary Fighter Code", SeasonNarrative."Secondary Fighter Code", SeasonNarrative."Win-Loss Record");
            SeasonNarrative."Narrative Type"::"Underdog Story":
                Content := StrSubstNo('%1''s incredible journey continues. From underdog to championship contender!',
                    SeasonNarrative."Primary Fighter Code");
            SeasonNarrative."Narrative Type"::"Rising Star":
                Content := StrSubstNo('Rising star %1 takes the arena by storm. Witness the next legend in the making!',
                    SeasonNarrative."Primary Fighter Code");
            else
                Content := SeasonNarrative.Title + ': ' + SeasonNarrative.Description;
        end;

        exit(Content);
    end;
}
