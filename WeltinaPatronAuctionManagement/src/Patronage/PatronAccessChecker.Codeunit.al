namespace Nubimancy.PatronAuction.Patronage;

/// <summary>
/// Validates patron tier eligibility before allowing registration for a VIP access event,
/// then creates the VIPEventAttendee record when eligibility is confirmed.
///
/// Tier mapping (PatronageLevel → PatronAccessTier):
///   Bronze  → Standard
///   Silver  → Standard
///   Gold    → VIP
///   Platinum → VIP
///   Founding → Founding
///
/// Logic:
///   Standard events accept all patron levels (Bronze and above).
///   VIP events require Gold, Platinum, or Founding.
///   Founding events require Founding only.
///
/// Call RegisterPatron() from the VIPAccessEventCard or VIPAccessEventList to
/// register a patron. The codeunit performs all validation and raises an error if
/// the patron is ineligible or the event is not accepting registrations.
/// </summary>
codeunit 57042 PatronAccessChecker
{
    /// <summary>
    /// Attempts to register PatronNo for the given VIPAccessEvent.
    /// Validates:
    ///   1. Event status must be Open.
    ///   2. Event capacity not exceeded.
    ///   3. Patron not already registered.
    ///   4. Patron's PatronageLevel meets the event's MinAccessTier.
    /// On success, inserts a VIPEventAttendee record with the patron's current tier snapshot.
    /// </summary>
    procedure RegisterPatron(var AccessEvent: Record VIPAccessEvent; PatronNo: Code[20])
    var
        Customer: Record Customer;
        Attendee: Record VIPEventAttendee;
        RequiredTier: Enum PatronAccessTier;
        EffectiveTier: Enum PatronAccessTier;
    begin
        // 1. Event must be accepting registrations
        if AccessEvent.Status <> AccessEvent.Status::Open then
            Error(EventNotOpenErr, AccessEvent.EventNo, AccessEvent.Status);

        // 2. Capacity check
        AccessEvent.CalcFields(AccessEvent.RegistrationCount);
        if (AccessEvent.Capacity > 0) and (AccessEvent.RegistrationCount >= AccessEvent.Capacity) then
            Error(EventFullErr, AccessEvent.EventNo, AccessEvent.Capacity);

        // 3. Duplicate registration check
        if Attendee.Get(AccessEvent.EventNo, PatronNo) then
            Error(AlreadyRegisteredErr, PatronNo, AccessEvent.EventNo);

        // 4. Tier eligibility
        Customer.Get(PatronNo);
        RequiredTier := AccessEvent.MinAccessTier;
        EffectiveTier := MapLevelToTier(Customer.PTEPatronageLevel);

        if not MeetsTierRequirement(EffectiveTier, RequiredTier) then
            Error(
                InsufficientTierErr,
                PatronNo,
                Customer.Name,
                Format(EffectiveTier),
                Format(RequiredTier),
                AccessEvent.EventNo,
                AccessEvent.EventType);

        // All checks passed — create the attendee record
        Attendee.Init();
        Attendee.EventNo := AccessEvent.EventNo;
        Attendee.PatronNo := PatronNo;
        Attendee.RegisteredDate := Today();
        Attendee.Attended := false;
        Attendee.AccessTierAtRegistration := EffectiveTier;
        Attendee.Insert(true);
    end;

    /// <summary>
    /// Returns the PatronAccessTier that corresponds to the given PatronageLevel.
    /// Bronze/Silver map to Standard; Gold/Platinum map to VIP; Founding maps to Founding.
    /// </summary>
    procedure MapLevelToTier(PatronageLevel: Enum "Patronage Level"): Enum PatronAccessTier
    begin
        case PatronageLevel of
            "Patronage Level"::Founding:
                exit(PatronAccessTier::Founding);
            "Patronage Level"::Gold,
            "Patronage Level"::Platinum:
                exit(PatronAccessTier::VIP);
            else
                // Bronze, Silver, and the blank default → Standard
                exit(PatronAccessTier::Standard);
        end;
    end;

    /// <summary>
    /// Returns true if EffectiveTier satisfies RequiredTier.
    /// Tier hierarchy (ascending): Standard < VIP < Founding.
    /// A higher tier always satisfies a lower requirement.
    /// </summary>
    procedure MeetsTierRequirement(EffectiveTier: Enum PatronAccessTier; RequiredTier: Enum PatronAccessTier): Boolean
    begin
        // Compare ordinal values: higher ordinal = higher tier
        exit(EffectiveTier.AsInteger() >= RequiredTier.AsInteger());
    end;

    /// <summary>
    /// Convenience check used by UI pages to test eligibility without attempting registration.
    /// Returns true if the patron's current level meets the event's minimum tier.
    /// </summary>
    procedure IsPatronEligible(var AccessEvent: Record VIPAccessEvent; PatronNo: Code[20]): Boolean
    var
        Customer: Record Customer;
    begin
        if not Customer.Get(PatronNo) then
            exit(false);
        exit(MeetsTierRequirement(MapLevelToTier(Customer.PTEPatronageLevel), AccessEvent.MinAccessTier));
    end;

    var
        EventNotOpenErr: Label 'VIP Access Event %1 is not open for registration (current status: %2).', Comment = '%1 = event no., %2 = status';
        EventFullErr: Label 'VIP Access Event %1 has reached its capacity of %2 attendees.', Comment = '%1 = event no., %2 = capacity';
        AlreadyRegisteredErr: Label 'Patron %1 is already registered for VIP Access Event %2.', Comment = '%1 = patron no., %2 = event no.';
        InsufficientTierErr: Label 'Patron %1 (%2) has access tier %3, but VIP Access Event %4 (%5) requires %6 or higher.', Comment = '%1 = patron no., %2 = patron name, %3 = effective tier, %4 = event no., %5 = event type, %6 = required tier';
}
