namespace Nubimancy.SportsBroadcasting.Integration;

using Nubimancy.SportsBroadcasting.Communication;
using Nubimancy.SportsBroadcasting.Narrative;

codeunit 55043 "Guard Placement News Generator"
{
    /// <summary>
    /// Generates news content for fighter career transitions to guard placements.
    /// Integrates with Bran's Caravans for retired fighter career tracking.
    /// </summary>

    procedure GenerateRetirementNews(FighterCode: Code[20]; FighterName: Text[100]; YearsOfService: Integer; Achievements: Text)
    var
        BroadcastMessage: Record "Broadcast Message";
        HallOfFameEntry: Record "Hall of Fame Entry";
        DistributionEngine: Codeunit "Broadcast Distribution Engine";
        MessageNo: Code[20];
        Content: Text;
    begin
        MessageNo := GetNextBroadcastMessageNo();

        // Create broadcast message
        BroadcastMessage.Init();
        BroadcastMessage."Message No." := MessageNo;
        BroadcastMessage."Message Type" := BroadcastMessage."Message Type"::"Fighter News";
        BroadcastMessage.Subject := StrSubstNo('%1 Announces Retirement', FighterName);
        BroadcastMessage.Priority := BroadcastMessage.Priority::Normal;
        BroadcastMessage."Distribution Channel" := BroadcastMessage."Distribution Channel"::"Scroll Network";
        BroadcastMessage."Auto-Generated" := true;
        BroadcastMessage.Insert();

        // Generate content
        Content := StrSubstNo('Fighter Retirement Announcement\', '');
        Content += StrSubstNo('After %1 years of honorable service in the arenas, %2 has announced retirement from competitive fighting.\', YearsOfService, FighterName);
        Content += StrSubstNo('Career Highlights: %1\', Achievements);
        Content += '\The fighter community honors this dedicated warrior. May their next journey bring equal glory.';

        BroadcastMessage.SetContent(Content);

        // Add all cities
        DistributionEngine.AddAllCitiesAsRecipients(MessageNo);

        BroadcastMessage.Status := BroadcastMessage.Status::"Ready to Send";
        BroadcastMessage.Modify();

        DistributionEngine.DistributeBroadcast(BroadcastMessage);

        // Create Hall of Fame consideration entry if achievements warrant
        if YearsOfService >= 10 then
            CreateHallOfFameEntry(FighterCode, FighterName, YearsOfService, Achievements);
    end;

    procedure GenerateGuardPlacementNews(FighterCode: Code[20]; FighterName: Text[100]; GuardRole: Text[100]; CaravanRoute: Text[100])
    var
        BroadcastMessage: Record "Broadcast Message";
        DistributionEngine: Codeunit "Broadcast Distribution Engine";
        MessageNo: Code[20];
        Content: Text;
    begin
        MessageNo := GetNextBroadcastMessageNo();

        // Create broadcast message
        BroadcastMessage.Init();
        BroadcastMessage."Message No." := MessageNo;
        BroadcastMessage."Message Type" := BroadcastMessage."Message Type"::"Fighter News";
        BroadcastMessage.Subject := StrSubstNo('Former Fighter %1 Joins Caravan Guard Corps', FighterName);
        BroadcastMessage.Priority := BroadcastMessage.Priority::Normal;
        BroadcastMessage."Distribution Channel" := BroadcastMessage."Distribution Channel"::"Scroll Network";
        BroadcastMessage."Auto-Generated" := true;
        BroadcastMessage.Insert();

        // Generate content
        Content := StrSubstNo('Career Transition News\', '');
        Content += StrSubstNo('Former arena champion %1 has joined Bran''s Caravan Guard Corps.\', FighterName);
        Content += StrSubstNo('New Role: %1\', GuardRole);
        Content += StrSubstNo('Assignment: %1 route protection\', CaravanRoute);
        Content += '\The skills honed in the arena now protect travelers across the realm. We wish them success in this new chapter.';

        BroadcastMessage.SetContent(Content);

        // Add all cities
        DistributionEngine.AddAllCitiesAsRecipients(MessageNo);

        BroadcastMessage.Status := BroadcastMessage.Status::"Ready to Send";
        BroadcastMessage.Modify();

        DistributionEngine.DistributeBroadcast(BroadcastMessage);
    end;

    local procedure CreateHallOfFameEntry(FighterCode: Code[20]; FighterName: Text[100]; YearsOfService: Integer; Achievements: Text)
    var
        HallOfFameEntry: Record "Hall of Fame Entry";
    begin
        HallOfFameEntry.Init();
        HallOfFameEntry."Entry Type" := HallOfFameEntry."Entry Type"::"Fighter Legend";
        HallOfFameEntry."Inductee Name" := FighterName;
        HallOfFameEntry."Fighter Code" := FighterCode;
        HallOfFameEntry."Induction Date" := Today();
        HallOfFameEntry."Total Seasons" := YearsOfService;
        HallOfFameEntry."Achievement Summary" := CopyStr(Achievements, 1, MaxStrLen(HallOfFameEntry."Achievement Summary"));
        HallOfFameEntry.Insert();
    end;

    local procedure GetNextBroadcastMessageNo(): Code[20]
    var
        BroadcastMessage: Record "Broadcast Message";
        NewNo: Integer;
    begin
        if BroadcastMessage.FindLast() then begin
            if Evaluate(NewNo, CopyStr(BroadcastMessage."Message No.", 3)) then
                exit('BM' + Format(NewNo + 1, 0, '<Integer,6><Filler Character,0>'));
        end;
        exit('BM000001');
    end;

    procedure TrackCareerTransition(FighterCode: Code[20]; TransitionType: Text; NewRole: Text; Notes: Text)
    var
        SeasonNarrative: Record "Season Narrative";
        NarrativeCode: Code[20];
    begin
        // Create narrative for career transition
        NarrativeCode := GetNextNarrativeCode();

        SeasonNarrative.Init();
        SeasonNarrative."Narrative Code" := NarrativeCode;
        SeasonNarrative."Narrative Type" := SeasonNarrative."Narrative Type"::"Veteran Legacy";
        SeasonNarrative.Title := StrSubstNo('%1 Career Transition', FighterCode);
        SeasonNarrative."Primary Fighter Code" := FighterCode;
        SeasonNarrative.Description := CopyStr(Notes, 1, MaxStrLen(SeasonNarrative.Description));
        SeasonNarrative.Status := SeasonNarrative.Status::Resolved;
        SeasonNarrative."Start Date" := Today();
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
}
