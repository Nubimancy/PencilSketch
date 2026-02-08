namespace Nubimancy.SportsBroadcasting.Integration;

using Nubimancy.SportsBroadcasting.Communication;
using Nubimancy.SportsBroadcasting.Promotion;

codeunit 55041 "Tavern Network Coordinator"
{
    /// <summary>
    /// Coordinates with Thorin's Port & Pour tavern network for promotional campaigns.
    /// Manages watch party coordination and tavern announcements.
    /// </summary>

    procedure CoordinateTavernPromotion(CampaignNo: Code[20]): Boolean
    var
        PromotionalCampaign: Record "Promotional Campaign";
        BroadcastMessage: Record "Broadcast Message";
        DistributionEngine: Codeunit "Broadcast Distribution Engine";
        MessageNo: Code[20];
    begin
        if not PromotionalCampaign.Get(CampaignNo) then
            exit(false);

        if not PromotionalCampaign."Include Tavern Network" then
            exit(false);

        // Create broadcast message for tavern network
        MessageNo := GetNextBroadcastMessageNo();

        BroadcastMessage.Init();
        BroadcastMessage."Message No." := MessageNo;
        BroadcastMessage."Message Type" := BroadcastMessage."Message Type"::"General Announcement";
        BroadcastMessage.Subject := PromotionalCampaign."Campaign Name";
        BroadcastMessage.Priority := BroadcastMessage.Priority::Normal;
        BroadcastMessage."Distribution Channel" := BroadcastMessage."Distribution Channel"::"Tavern Announcements";
        BroadcastMessage."Include Tavern Network" := true;
        BroadcastMessage.Insert();

        // Set content from campaign
        BroadcastMessage.SetContent(GenerateTavernContent(PromotionalCampaign));

        // Add tavern hub recipients
        AddTavernHubRecipients(MessageNo);

        BroadcastMessage.Status := BroadcastMessage.Status::"Ready to Send";
        BroadcastMessage.Modify();

        DistributionEngine.DistributeBroadcast(BroadcastMessage);

        exit(true);
    end;

    local procedure GenerateTavernContent(PromotionalCampaign: Record "Promotional Campaign"): Text
    var
        Content: Text;
    begin
        Content := PromotionalCampaign.GetContent();

        if PromotionalCampaign."Tavern Watch Party" then
            Content += '\Watch Party Details: Special ale pricing during matches, betting pools open, reserved seating for early arrivals.';

        exit(Content);
    end;

    local procedure AddTavernHubRecipients(MessageNo: Code[20])
    var
        DistributionEngine: Codeunit "Broadcast Distribution Engine";
    begin
        // Integration point: Add tavern hub recipients from Thorin's Port & Pour
        // For now, add as tavern hub type
        DistributionEngine.AddRecipient(MessageNo, "Broadcast Recipient Type"::"Tavern Hub", 'TAVERN-001', 'The Frothing Mug');
        DistributionEngine.AddRecipient(MessageNo, "Broadcast Recipient Type"::"Tavern Hub", 'TAVERN-002', 'Dragon''s Rest Inn');
        DistributionEngine.AddRecipient(MessageNo, "Broadcast Recipient Type"::"Tavern Hub", 'TAVERN-003', 'Stormwind Tavern');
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

    procedure RecordWatchPartyEngagement(TavernCode: Code[20]; EventNo: Code[20]; AttendanceCount: Integer)
    var
        FanEngagementMetric: Record "Fan Engagement Metric";
    begin
        FanEngagementMetric.Init();
        FanEngagementMetric."Metric Type" := FanEngagementMetric."Metric Type"::"Tavern Watch Party";
        FanEngagementMetric."Measurement Date" := Today();
        FanEngagementMetric."Event No." := EventNo;
        FanEngagementMetric."Attendance Count" := AttendanceCount;
        FanEngagementMetric."Baseline Attendance" := 50; // Average tavern attendance
        FanEngagementMetric.Insert();
    end;

    procedure GetTavernEngagementSummary(EventNo: Code[20]): Text
    var
        FanEngagementMetric: Record "Fan Engagement Metric";
        TotalAttendance: Integer;
        TavernCount: Integer;
        Summary: Text;
    begin
        FanEngagementMetric.SetRange("Event No.", EventNo);
        FanEngagementMetric.SetRange("Metric Type", FanEngagementMetric."Metric Type"::"Tavern Watch Party");
        FanEngagementMetric.SetLoadFields("Attendance Count");
        if FanEngagementMetric.FindSet() then begin
            repeat
                TotalAttendance += FanEngagementMetric."Attendance Count";
                TavernCount += 1;
            until FanEngagementMetric.Next() = 0;
        end;

        if TavernCount > 0 then
            Summary := StrSubstNo('Tavern Watch Parties: %1 taverns, %2 total attendees (avg %3 per tavern)',
                TavernCount, TotalAttendance, Round(TotalAttendance / TavernCount, 1))
        else
            Summary := 'No tavern watch party data recorded';

        exit(Summary);
    end;
}
