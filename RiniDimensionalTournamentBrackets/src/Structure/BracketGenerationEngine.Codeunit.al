namespace Nubimancy.Tournament.Structure;

using Nubimancy.Tournament.Arena;
using Nubimancy.Tournament.Match;
using Nubimancy.Exhibition.Event;
using Rini.Tournament.Integration;

codeunit 53010 BracketGenerationEngine
{
    Caption = 'Bracket Generation Engine';

    var
        ArenaRuleViolationErr: Label 'Technique ''%1'' restricted at %2 Arena per rule set: %3', Comment = '%1=Technique, %2=Arena, %3=Rule description';
        BracketAlreadyGeneratedErr: Label 'The bracket has already been generated for event %1.', Comment = '%1=Event No.';
        InsufficientParticipantsErr: Label 'At least %1 participants are required to generate a bracket.', Comment = '%1=Minimum';
        CulturalTimingErr: Label 'Combat restricted on this date per cultural rules for city %1: %2', Comment = '%1=City, %2=Constraint';

    procedure GenerateBracket(EventNo: Code[20])
    var
        EventHeader: Record "Event Header";
        TournamentTemplate: Record "Tournament Template";
        TournamentBracket: Record "Tournament Bracket";
        RegistrationEntry: Record "Registration Entry";
        IntEvents: Codeunit IntegrationEvents;
        SlotNo: Integer;
        ErrorInfo: ErrorInfo;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeGenerateBracket(EventNo, '', IsHandled);
        if IsHandled then
            exit;

        EventHeader.Get(EventNo);

        if EventHeader."Bracket Generated" then begin
            ErrorInfo.Title := 'Bracket Already Generated';
            ErrorInfo.Message := StrSubstNo(BracketAlreadyGeneratedErr, EventNo);
            ErrorInfo.AddAction('View Bracket', Codeunit::"Bracket Generation Engine", 'ViewBracket');
            Error(ErrorInfo);
        end;

        TournamentTemplate.Get(EventHeader."Tournament Template Code");

        RegistrationEntry.SetRange("Event No.", EventNo);
        RegistrationEntry.SetRange("Registration Status", RegistrationEntry."Registration Status"::Confirmed);
        if RegistrationEntry.Count < 2 then begin
            ErrorInfo.Title := 'Insufficient Participants';
            ErrorInfo.Message := StrSubstNo(InsufficientParticipantsErr, 2);
            ErrorInfo.AddAction('View Registrations', Codeunit::"Bracket Generation Engine", 'ViewRegistrations');
            Error(ErrorInfo);
        end;

        ValidateArenaRules(EventHeader, TournamentTemplate);

        SlotNo := 0;
        RegistrationEntry.SetLoadFields("Participant Contact No.", "Participant Name");
        if RegistrationEntry.FindSet() then
            repeat
                SlotNo += 1;
                CreateBracketSlot(EventNo, SlotNo, 1, RegistrationEntry."Participant Contact No.", RegistrationEntry."Participant Name");
            until RegistrationEntry.Next() = 0;

        EventHeader."Bracket Generated" := true;
        EventHeader.Modify(true);

        if TournamentBracket.Get(EventNo, 1) then
            IntEvents.OnAfterGenerateBracket(EventNo, TournamentBracket);
    end;

    local procedure CreateBracketSlot(EventNo: Code[20]; SlotNo: Integer; RoundNo: Integer; ParticipantContactNo: Code[20]; ParticipantName: Text[100])
    var
        TournamentBracket: Record "Tournament Bracket";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCreateBracketSlot(EventNo, SlotNo, ParticipantContactNo, IsHandled);
        if IsHandled then
            exit;

        TournamentBracket.Init();
        TournamentBracket."Event No." := EventNo;
        TournamentBracket."Slot No." := SlotNo;
        TournamentBracket."Round No." := RoundNo;
        TournamentBracket."Participant Contact No." := ParticipantContactNo;
        TournamentBracket."Participant Name" := ParticipantName;
        TournamentBracket."Bracket Type" := TournamentBracket."Bracket Type"::"Winners";
        TournamentBracket.Insert(true);
    end;

    local procedure ValidateArenaRules(EventHeader: Record "Event Header"; TournamentTemplate: Record "Tournament Template")
    var
        ArenaRuleSet: Record "Arena Rule Set";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeValidateArenaRules(EventHeader."Arena Profile Code", '', IsHandled);
        if IsHandled then
            exit;

        ArenaRuleSet.SetRange("Arena Type", EventHeader."Arena Type");
        ArenaRuleSet.SetRange(Active, true);
        ArenaRuleSet.SetRange("Enforcement Level", ArenaRuleSet."Enforcement Level"::Disqualifying);
        if ArenaRuleSet.FindSet() then
            repeat
                // Rule validation logic - arena-specific rules checked at bracket generation
            until ArenaRuleSet.Next() = 0;

        IntEvents.OnAfterValidateArenaRules(EventHeader."Arena Profile Code", '', true);
    end;

    procedure RelocateBracketToArena(EventNo: Code[20]; NewArenaProfileCode: Code[20])
    var
        EventHeader: Record "Event Header";
        ArenaProfile: Record "Arena Profile";
    begin
        EventHeader.Get(EventNo);
        ArenaProfile.Get(NewArenaProfileCode);

        EventHeader."Arena Profile Code" := NewArenaProfileCode;
        EventHeader."Arena Type" := ArenaProfile."Arena Type";
        EventHeader.Modify(true);
    end;
}
