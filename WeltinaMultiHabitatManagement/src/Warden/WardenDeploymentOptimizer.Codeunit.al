namespace Nubimancy.MultiHabitat.Warden;

using Nubimancy.CoreFoundation.Guild;

codeunit 58002 WardenDeploymentOptimizer
{
    /// Suggests the best Warden assignment for a mission based on expertise, location, and availability.
    procedure SuggestAssignment(MissionNo: Code[20]): Code[20]
    var
        WardenMission: Record "Warden Mission";
        WardenTerritory: Record "Warden Territory";
        GuildMember: Record "Guild Member";
        IntEvents: Codeunit IntegrationEvents;
        BestWardenCode: Code[20];
        BestScore: Decimal;
        CurrentScore: Decimal;
        IsHandled: Boolean;
        MissionNotExistErr: Label 'Mission %1 does not exist.', Comment = '%1 = Mission No.';
        TerritoryNotExistErr: Label 'Territory %1 does not exist.', Comment = '%1 = Territory Code';
        ErrorInfo: ErrorInfo;
    begin
        IntEvents.OnBeforeAssignWardenToZone('', '', IsHandled);
        if IsHandled then
            exit('');

        if not WardenMission.Get(MissionNo) then begin
            ErrorInfo.Title := 'Mission Not Found';
            ErrorInfo.Message := StrSubstNo(MissionNotExistErr, MissionNo);
            ErrorInfo.AddAction('Open Mission List', Codeunit::"Warden Deployment Optimizer", 'OpenMissionList');
            Error(ErrorInfo);
        end;

        if not WardenTerritory.Get(WardenMission."Territory Code") then begin
            ErrorInfo.Title := 'Territory Not Found';
            ErrorInfo.Message := StrSubstNo(TerritoryNotExistErr, WardenMission."Territory Code");
            ErrorInfo.AddAction('Open Territory List', Codeunit::"Warden Deployment Optimizer", 'OpenTerritoryList');
            Error(ErrorInfo);
        end;

        BestScore := 0;
        BestWardenCode := '';

        GuildMember.SetRange(Status, GuildMember.Status::Active);
        GuildMember.SetRange("Is Warden", true);
        GuildMember.SetLoadFields("Member No.", "Warden Territory Code", "Species Expertise", "Warden Certifications", "Warden Success Rate (%)", "Warden Compliance Score (%)");
        if GuildMember.FindSet() then
            repeat
                CurrentScore := CalculateMatchScore(GuildMember, WardenTerritory, WardenMission);
                if CurrentScore > BestScore then begin
                    BestScore := CurrentScore;
                    BestWardenCode := GuildMember."Member No.";
                end;
            until GuildMember.Next() = 0;

        if BestWardenCode <> '' then
            IntEvents.OnAfterAssignWardenToZone(BestWardenCode, WardenMission."Territory Code");

        exit(BestWardenCode);
    end;

    /// Calculates a match score for a Warden against a territory and mission.
    /// Higher scores indicate better suitability.
    local procedure CalculateMatchScore(GuildMember: Record "Guild Member"; WardenTerritory: Record "Warden Territory"; WardenMission: Record "Warden Mission"): Decimal
    var
        Score: Decimal;
    begin
        Score := 0;

        // Territory match: Warden already assigned to this territory
        if GuildMember."Warden Territory Code" = WardenTerritory.Code then
            Score += 40;

        // Expertise match: species expertise matches territory requirements
        if (WardenTerritory."Species Expertise Required" <> '') and
           (StrPos(GuildMember."Species Expertise", WardenTerritory."Species Expertise Required") > 0) then
            Score += 30;

        // Certification match: check if certifications are relevant
        if GuildMember."Warden Certifications" <> '' then
            Score += 10;

        // Performance history: higher success rate gets bonus
        if GuildMember."Warden Success Rate (%)" >= 80 then
            Score += 10;

        // Compliance record: higher compliance gets bonus
        if GuildMember."Warden Compliance Score (%)" >= 90 then
            Score += 10;

        exit(Score);
    end;

    /// Validates that a Warden is suitable for a specific mission.
    /// Returns true if the Warden meets minimum requirements.
    procedure ValidateWardenSuitability(WardenCode: Code[20]; MissionNo: Code[20]; var ReasonText: Text[250]): Boolean
    var
        GuildMember: Record "Guild Member";
        WardenMission: Record "Warden Mission";
        WardenTerritory: Record "Warden Territory";
    begin
        if not GuildMember.Get('', WardenCode) then begin
            ReasonText := 'Warden not found.';
            exit(false);
        end;

        if not GuildMember."Is Warden" then begin
            ReasonText := 'Guild member is not a registered Warden.';
            exit(false);
        end;

        if GuildMember.Status <> GuildMember.Status::Active then begin
            ReasonText := 'Warden is not in Active status.';
            exit(false);
        end;

        if not WardenMission.Get(MissionNo) then begin
            ReasonText := 'Mission not found.';
            exit(false);
        end;

        if WardenTerritory.Get(WardenMission."Territory Code") then
            if (WardenTerritory."Species Expertise Required" <> '') and
               (StrPos(GuildMember."Species Expertise", WardenTerritory."Species Expertise Required") = 0) then begin
                ReasonText := 'Warden missing required species expertise: ' + WardenTerritory."Species Expertise Required";
                exit(false);
            end;

        ReasonText := '';
        exit(true);
    end;
}
