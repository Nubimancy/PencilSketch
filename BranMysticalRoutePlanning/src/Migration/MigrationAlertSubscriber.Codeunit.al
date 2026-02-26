namespace Nubimancy.MysticalRoute.Migration;

using Nubimancy.CoreFoundation.Integration;

/// <summary>
/// Subscribes to CrossHeroRelayEvents.OnCreatureMigrationHazardAlerted in NimbusCoreFoundation.
/// When WeltinaMultiHabitatManagement raises a migration hazard alert via the relay codeunit,
/// this subscriber inserts a CreatureMigrationAlert record so that Bran's route planners
/// automatically see active migration corridors as hazard flags on their routes without
/// manual data entry.
/// </summary>
codeunit 50004 MigrationAlertSubscriber
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::CrossHeroRelayEvents, 'OnCreatureMigrationHazardAlerted', '', false, false)]
    local procedure HandleCreatureMigrationHazardAlerted(SpeciesCode: Code[20]; CorridorFrom: Code[20]; CorridorTo: Code[20]; Severity: Integer; MigrationDate: Date; Notes: Text[250])
    var
        CreatureMigrationAlert: Record "Creature Migration Alert";
        AlertNo: Code[20];
    begin
        AlertNo := GenerateAlertNo();

        CreatureMigrationAlert.Init();
        CreatureMigrationAlert."Alert No." := AlertNo;
        CreatureMigrationAlert.Species := SpeciesCode;
        CreatureMigrationAlert."Corridor From" := CorridorFrom;
        CreatureMigrationAlert."Corridor To" := CorridorTo;
        CreatureMigrationAlert.Severity := Severity;
        CreatureMigrationAlert."Migration Date" := MigrationDate;
        CreatureMigrationAlert."Received Date/Time" := CurrentDateTime();
        CreatureMigrationAlert.Notes := Notes;
        CreatureMigrationAlert.Acknowledged := false;
        CreatureMigrationAlert.Insert(true);
    end;

    local procedure GenerateAlertNo(): Code[20]
    var
        CreatureMigrationAlert: Record "Creature Migration Alert";
    begin
        CreatureMigrationAlert.SetCurrentKey("Alert No.");
        if CreatureMigrationAlert.FindLast() then
            exit(IncStr(CreatureMigrationAlert."Alert No."));
        exit('MIG-000001');
    end;
}
