namespace Nubimancy.SportsBroadcasting.Integration;

using Nubimancy.Exhibition.Events;
using Nubimancy.SportsBroadcasting.Communication;
using Nubimancy.SportsBroadcasting.Narrative;

codeunit 55040 "Event Feed Manager"
{
    /// <summary>
    /// Manages real-time event feed integration for broadcasting.
    /// Handles match results, bracket updates, and career milestones.
    /// </summary>

    [EventSubscriber(ObjectType::Table, Database::"Event Header", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnEventCompleted(var Rec: Record "Event Header")
    begin
        // Check if event is completed and auto-broadcast is enabled
        if Rec."Auto-Broadcast Results" then
            BroadcastEventResults(Rec);
    end;

    procedure BroadcastEventResults(EventHeader: Record "Event Header")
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
        BroadcastMessage."Message Type" := BroadcastMessage."Message Type"::"Match Result";
        BroadcastMessage.Subject := StrSubstNo('Event Results: %1', EventHeader."Event Name");
        BroadcastMessage.Priority := EventHeader."Broadcast Priority";
        BroadcastMessage."Source Event No." := EventHeader."Event No.";
        BroadcastMessage."Distribution Channel" := BroadcastMessage."Distribution Channel"::"Scroll Network";
        BroadcastMessage."Include Tavern Network" := EventHeader."Include in Tavern Network";
        BroadcastMessage."Auto-Generated" := true;
        BroadcastMessage.Insert();

        // Set content
        Content := GenerateEventResultsContent(EventHeader);
        BroadcastMessage.SetContent(Content);

        // Add recipients from distribution list
        ParseAndAddRecipients(MessageNo, EventHeader."Broadcast Distribution List");

        // Mark ready to send
        BroadcastMessage.Status := BroadcastMessage.Status::"Ready to Send";
        BroadcastMessage.Modify();

        // Distribute
        DistributionEngine.DistributeBroadcast(BroadcastMessage);

        // Update event with last broadcast
        EventHeader."Last Broadcast Message No." := MessageNo;
        EventHeader.Modify();
    end;

    local procedure GenerateEventResultsContent(EventHeader: Record "Event Header"): Text
    var
        Content: Text;
    begin
        Content := StrSubstNo('Event Update: %1\', EventHeader."Event Name");
        Content += StrSubstNo('Location: %1\', EventHeader."City Code");
        Content += StrSubstNo('Date: %1\', EventHeader."Event Date");
        Content += '\Event completed successfully. Full results available at your local arena office.';
        exit(Content);
    end;

    local procedure ParseAndAddRecipients(MessageNo: Code[20]; DistributionList: Text)
    var
        DistributionEngine: Codeunit "Broadcast Distribution Engine";
    begin
        // If distribution list is "ALL", add all cities
        if UpperCase(DistributionList) = 'ALL' then
            DistributionEngine.AddAllCitiesAsRecipients(MessageNo)
        else
            // Parse comma-separated list of city codes
            ParseRecipientList(MessageNo, DistributionList);
    end;

    local procedure ParseRecipientList(MessageNo: Code[20]; DistributionList: Text)
    var
        DistributionEngine: Codeunit "Broadcast Distribution Engine";
        CityCode: Code[20];
        Position: Integer;
        CurrentItem: Text;
    begin
        // Simple parser for comma-separated city codes
        while StrLen(DistributionList) > 0 do begin
            Position := StrPos(DistributionList, ',');
            if Position > 0 then begin
                CurrentItem := CopyStr(DistributionList, 1, Position - 1);
                DistributionList := CopyStr(DistributionList, Position + 1);
            end else begin
                CurrentItem := DistributionList;
                DistributionList := '';
            end;

            CurrentItem := DelChr(CurrentItem, '<>', ' ');
            if CurrentItem <> '' then begin
                CityCode := CopyStr(CurrentItem, 1, 20);
                DistributionEngine.AddRecipient(MessageNo, "Broadcast Recipient Type"::City, CityCode, '');
            end;
        end;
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

    procedure BroadcastBracketUpdate(TournamentCode: Code[20]; UpdateMessage: Text)
    var
        BroadcastMessage: Record "Broadcast Message";
        DistributionEngine: Codeunit "Broadcast Distribution Engine";
        MessageNo: Code[20];
    begin
        MessageNo := GetNextBroadcastMessageNo();

        BroadcastMessage.Init();
        BroadcastMessage."Message No." := MessageNo;
        BroadcastMessage."Message Type" := BroadcastMessage."Message Type"::"Ranking Update";
        BroadcastMessage.Subject := StrSubstNo('Tournament Bracket Update: %1', TournamentCode);
        BroadcastMessage.Priority := BroadcastMessage.Priority::High;
        BroadcastMessage."Related Tournament Code" := TournamentCode;
        BroadcastMessage."Distribution Channel" := BroadcastMessage."Distribution Channel"::"Crystal Broadcasting";
        BroadcastMessage."Auto-Generated" := true;
        BroadcastMessage.Insert();

        BroadcastMessage.SetContent(UpdateMessage);

        // Add all cities for tournament updates
        DistributionEngine.AddAllCitiesAsRecipients(MessageNo);

        BroadcastMessage.Status := BroadcastMessage.Status::"Ready to Send";
        BroadcastMessage.Modify();

        DistributionEngine.DistributeBroadcast(BroadcastMessage);
    end;

    procedure BroadcastCareerMilestone(FighterCode: Code[20]; MilestoneType: Text; MilestoneDescription: Text)
    var
        BroadcastMessage: Record "Broadcast Message";
        NarrativeTracker: Codeunit "Narrative Tracker";
        DistributionEngine: Codeunit "Broadcast Distribution Engine";
        MessageNo: Code[20];
    begin
        MessageNo := GetNextBroadcastMessageNo();

        BroadcastMessage.Init();
        BroadcastMessage."Message No." := MessageNo;
        BroadcastMessage."Message Type" := BroadcastMessage."Message Type"::"Career Milestone";
        BroadcastMessage.Subject := StrSubstNo('Fighter Milestone: %1', FighterCode);
        BroadcastMessage.Priority := BroadcastMessage.Priority::Normal;
        BroadcastMessage."Distribution Channel" := BroadcastMessage."Distribution Channel"::"Scroll Network";
        BroadcastMessage."Auto-Generated" := true;
        BroadcastMessage.Insert();

        BroadcastMessage.SetContent(MilestoneDescription);

        // Add all cities
        DistributionEngine.AddAllCitiesAsRecipients(MessageNo);

        BroadcastMessage.Status := BroadcastMessage.Status::"Ready to Send";
        BroadcastMessage.Modify();

        DistributionEngine.DistributeBroadcast(BroadcastMessage);

        // Create narrative entry
        NarrativeTracker.ProcessCareerMilestone(FighterCode, MilestoneType, MilestoneDescription);
    end;

    procedure BroadcastQualificationAnnouncement(SeasonCode: Code[20]; QualifiedFightersList: Text)
    var
        BroadcastMessage: Record "Broadcast Message";
        DistributionEngine: Codeunit "Broadcast Distribution Engine";
        MessageNo: Code[20];
        Content: Text;
    begin
        MessageNo := GetNextBroadcastMessageNo();

        BroadcastMessage.Init();
        BroadcastMessage."Message No." := MessageNo;
        BroadcastMessage."Message Type" := BroadcastMessage."Message Type"::"Qualification Announcement";
        BroadcastMessage.Subject := StrSubstNo('Season %1 Qualification Complete', SeasonCode);
        BroadcastMessage.Priority := BroadcastMessage.Priority::Urgent;
        BroadcastMessage."Distribution Channel" := BroadcastMessage."Distribution Channel"::"Crystal Broadcasting";
        BroadcastMessage."Include Tavern Network" := true;
        BroadcastMessage."Auto-Generated" := true;
        BroadcastMessage.Insert();

        Content := StrSubstNo('Season %1 Qualification Complete!\', SeasonCode);
        Content += 'The following fighters have qualified for The Peak Championship:\';
        Content += QualifiedFightersList;

        BroadcastMessage.SetContent(Content);

        // Add all cities and tavern network
        DistributionEngine.AddAllCitiesAsRecipients(MessageNo);

        BroadcastMessage.Status := BroadcastMessage.Status::"Ready to Send";
        BroadcastMessage.Modify();

        DistributionEngine.DistributeBroadcast(BroadcastMessage);
    end;
}
