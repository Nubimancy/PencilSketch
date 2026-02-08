namespace Nubimancy.MultiHabitat.Education;

using Nubimancy.MultiHabitat.Habitat;

codeunit 58001 Educ.AvailabilityEngine
{
    /// Determines whether a creature is available for educational interaction.
    /// Checks health status, behavioral state, and breeding status.
    /// Returns true if the creature is available.
    procedure CheckCreatureAvailability(CreatureNo: Code[20]; SessionDate: Date; var ReasonText: Text[250]): Boolean
    var
        IntEvents: Codeunit IntegrationEvents;
        IsAllowed: Boolean;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeAllowVisitorInteraction('', 0, IsAllowed, IsHandled);
        if IsHandled then
            exit(IsAllowed);

        // Check health status
        if not CheckHealthStatus(CreatureNo, ReasonText) then
            exit(false);

        // Check behavioral state (stress)
        if not CheckBehavioralState(CreatureNo, ReasonText) then
            exit(false);

        // Check breeding/nesting status
        if not CheckBreedingStatus(CreatureNo, ReasonText) then
            exit(false);

        ReasonText := '';
        exit(true);
    end;

    /// Checks whether a creature's health status allows educational interaction.
    local procedure CheckHealthStatus(CreatureNo: Code[20]; var ReasonText: Text[250]): Boolean
    begin
        // Integration point: reads from Creature Care PTE health data.
        // Returns false if creature health status is not Healthy.
        // Placeholder for cross-PTE integration with Advanced Creature Care Protocols.
        exit(true);
    end;

    /// Checks whether a creature's behavioral state allows educational interaction.
    local procedure CheckBehavioralState(CreatureNo: Code[20]; var ReasonText: Text[250]): Boolean
    begin
        // Integration point: reads from Creature Care PTE behavioral tracking.
        // Returns false if creature is stressed or exhibiting abnormal behavior.
        // Example: "Creature behavioral stress due to lunar cycle"
        exit(true);
    end;

    /// Checks whether a creature is in a breeding or nesting period.
    local procedure CheckBreedingStatus(CreatureNo: Code[20]; var ReasonText: Text[250]): Boolean
    begin
        // Integration point: reads from Creature Care PTE breeding data.
        // Returns false if creature is nesting or in active breeding.
        // Example: "Breeding/nesting period. Resume educational programs after hatch + 30 days."
        exit(true);
    end;

    /// Validates creature availability for all creatures in a given habitat for a session.
    procedure ValidateHabitatAvailability(HabitatCode: Code[20]; SessionDate: Date; var UnavailableCreatures: Text)
    var
        HabitatCreatureAssignment: Record "Habitat Creature Assignment";
        ReasonText: Text[250];
    begin
        UnavailableCreatures := '';
        HabitatCreatureAssignment.SetRange("Habitat Code", HabitatCode);
        HabitatCreatureAssignment.SetRange(Active, true);
        HabitatCreatureAssignment.SetLoadFields("Creature No.", "Creature Name");
        if HabitatCreatureAssignment.FindSet() then
            repeat
                if not CheckCreatureAvailability(HabitatCreatureAssignment."Creature No.", SessionDate, ReasonText) then
                    UnavailableCreatures += HabitatCreatureAssignment."Creature Name" + ': ' + ReasonText + '; ';
            until HabitatCreatureAssignment.Next() = 0;
    end;

    /// Updates session availability status based on creature checks.
    procedure UpdateSessionAvailability(var EducationalSession: Record "Educational Session")
    var
        ReasonText: Text[250];
        UnavailableCreatures: Text;
    begin
        ValidateHabitatAvailability(EducationalSession."Habitat Code", EducationalSession."Session Date", UnavailableCreatures);
        EducationalSession."Creatures Available" := (UnavailableCreatures = '');
        EducationalSession."Availability Notes" := CopyStr(UnavailableCreatures, 1, 250);
        EducationalSession.Modify();
    end;
}
