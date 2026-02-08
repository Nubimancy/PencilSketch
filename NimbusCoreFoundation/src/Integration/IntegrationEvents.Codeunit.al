namespace Nubimancy.CoreFoundation;

/// <summary>
/// Central integration event publisher for NimbusCoreFoundation extension.
/// All integration events are defined here to provide a single contract point for dependent extensions.
/// </summary>
codeunit 80799 IntegrationEvents
{
    // ================================================================================================
    // TRADE MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before validating a sales line for trade restrictions.
    /// Use this event to inject custom validation logic before standard checks.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateSalesLine(DocumentNo: Code[20]; CountryRegionCode: Code[10]; ItemCategoryCode: Code[20]; Quantity: Decimal; HeroCode: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after checking trade restrictions.
    /// Use this event to modify or override validation results.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCheckTradeRestrictions(CountryRegionCode: Code[10]; ItemCategoryCode: Code[20]; Quantity: Decimal; var ValidationResult: Enum "Nubimancy.CoreFoundation.Trade".ValidationResult)
    begin
    end;

    /// <summary>
    /// Raised after checking ethical restrictions.
    /// Use this event to add custom hero-specific ethical rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCheckEthicalRestrictions(HeroCode: Code[20]; ItemCategoryCode: Code[20]; var ValidationResult: Enum "Nubimancy.CoreFoundation.Trade".ValidationResult)
    begin
    end;

    /// <summary>
    /// Raised before logging a compliance check.
    /// Use this event to customize audit trail or integrate with external systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeLogComplianceCheck(DocumentType: Integer; DocumentNo: Code[20]; CountryRegionCode: Code[10]; ItemCategoryCode: Code[20]; RestrictionType: Enum "Restriction Type"; ValidationResult: Enum "Nubimancy.CoreFoundation.Trade".ValidationResult; var IsHandled: Boolean)
    begin
    end;

    // ================================================================================================
    // GUILD MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before finding certified guild members.
    /// Use this event to provide custom certification lookup logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeFindCertifiedMembers(CertificationCode: Code[20]; var TempGuildMember: Record GuildMember temporary; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after finding certified guild members.
    /// Use this event to filter or augment results.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterFindCertifiedMembers(CertificationCode: Code[20]; var TempGuildMember: Record GuildMember temporary)
    begin
    end;

    /// <summary>
    /// Raised before getting active member count for a guild type.
    /// Use this event to provide custom counting logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetActiveMemberCount(GuildType: Enum "Guild Type"; var MemberCount: Integer; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after getting active member count.
    /// Use this event to adjust count results.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGetActiveMemberCount(GuildType: Enum "Guild Type"; var MemberCount: Integer)
    begin
    end;

    /// <summary>
    /// Raised before determining if a member is cross-guild.
    /// Use this event to override cross-guild logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeIsCrossGuildMember(MemberNo: Code[20]; var IsCrossGuild: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after determining if a member is cross-guild.
    /// Use this event to modify determination results.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterIsCrossGuildMember(MemberNo: Code[20]; var IsCrossGuild: Boolean)
    begin
    end;

    // ================================================================================================
    // SETUP MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before retrieving the singleton setup record.
    /// Use this event to pre-populate setup in multi-company scenarios.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetGeneralSetupOnce(var GeneralSetup: Record GeneralSetup; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after retrieving the singleton setup record.
    /// Use this event to audit access or validate configuration.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGetGeneralSetupOnce(var GeneralSetup: Record GeneralSetup)
    begin
    end;

    /// <summary>
    /// Raised before modifying setup record.
    /// Use this event to validate configuration changes.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeModifyGeneralSetup(var GeneralSetup: Record GeneralSetup; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after modifying setup record.
    /// Use this event to trigger dependent reconfiguration or clear caches.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterModifyGeneralSetup(var GeneralSetup: Record GeneralSetup)
    begin
    end;

    /// <summary>
    /// Raised before inserting setup record.
    /// Use this event to set extension-specific defaults.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeInsertGeneralSetup(var GeneralSetup: Record GeneralSetup; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after inserting setup record.
    /// Use this event to create dependent configuration records.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterInsertGeneralSetup(var GeneralSetup: Record GeneralSetup)
    begin
    end;

    // ================================================================================================
    // COMMUNICATION MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before logging a message.
    /// Use this event to add validation, encryption, or routing rules.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeLogMessage(ContactNo: Code[20]; SourceRealmCode: Code[10]; DestRealmCode: Code[10]; ProtocolCode: Code[10]; MessageDescription: Text[250]; IsCrossBusiness: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after logging a message.
    /// Use this event to trigger notifications or replicate to external systems.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterLogMessage(var InteractionLogEntry: Record "Interaction Log Entry")
    begin
    end;

    /// <summary>
    /// Raised before selecting best communication protocol.
    /// Use this event to provide custom protocol selection logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetBestProtocol(Distance: Decimal; var ProtocolCode: Code[10]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after selecting best communication protocol.
    /// Use this event to override or adjust protocol selection.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGetBestProtocol(Distance: Decimal; var ProtocolCode: Code[10])
    begin
    end;

    /// <summary>
    /// Raised when no suitable protocol is found.
    /// Use this event to provide fallback protocol.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnGetBestProtocolNotFound(Distance: Decimal; var ProtocolCode: Code[10]; var IsHandled: Boolean)
    begin
    end;

    // ================================================================================================
    // CULTURAL MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before validating a transaction against cultural rules.
    /// Use this event to add custom rule types or temporary exceptions.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeValidateTransaction(CountryRegionCode: Code[10]; CityCode: Code[10]; ItemCategoryCode: Code[20]; var IsBlocked: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after validating a transaction.
    /// Use this event to override results or audit violations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterValidateTransaction(CountryRegionCode: Code[10]; CityCode: Code[10]; ItemCategoryCode: Code[20]; var IsBlocked: Boolean)
    begin
    end;

    /// <summary>
    /// Raised before getting cultural affinity description.
    /// Use this event to provide custom affinity resolution.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetCulturalAffinity(CountryRegionCode: Code[10]; CityCode: Code[10]; var AffinityDescription: Text; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after getting cultural affinity description.
    /// Use this event to augment or override descriptions.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGetCulturalAffinity(CountryRegionCode: Code[10]; CityCode: Code[10]; var AffinityDescription: Text)
    begin
    end;

    /// <summary>
    /// Raised before getting blocking rule description.
    /// Use this event to customize error messages or suggest alternatives.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetBlockingRuleDescription(CountryRegionCode: Code[10]; CityCode: Code[10]; ItemCategoryCode: Code[20]; var Description: Text; var IsHandled: Boolean)
    begin
    end;

    // ================================================================================================
    // LUNAR MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before calculating lunar phase.
    /// Use this event to override phase calculation for custom moon types.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCalculatePhase(TargetDate: Date; MoonType: Enum "Moon Type"; var CyclePhase: Enum "Cycle Phase"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after calculating lunar phase.
    /// Use this event to log or validate astronomical calculations.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCalculatePhase(TargetDate: Date; MoonType: Enum "Moon Type"; var CyclePhase: Enum "Cycle Phase")
    begin
    end;

    /// <summary>
    /// Raised before creating a business impact alert.
    /// Use this event to customize severity or filter alerts.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCreateAlert(AlertDate: Date; ImpactType: Enum "Business Impact Type"; Severity: Integer; Description: Text; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after creating a business impact alert.
    /// Use this event to send notifications or update dashboards.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCreateAlert(var BusinessImpactAlert: Record "Business Impact Alert")
    begin
    end;

    // ================================================================================================
    // GEOGRAPHIC MODULE EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised before resolving effective climate zone for a city.
    /// Use this event to apply seasonal variations or microclimate logic.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeGetEffectiveClimateZone(var City: Record City; var ClimateZone: Enum "Climate Zone"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after resolving effective climate zone.
    /// Use this event to log or validate climate resolution.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterGetEffectiveClimateZone(var City: Record City; var ClimateZone: Enum "Climate Zone")
    begin
    end;

    // ================================================================================================
    // EXTENSIONS MODULE EVENTS (Table Extensions)
    // ================================================================================================

    /// <summary>
    /// Raised before validating City Code on Customer/Vendor/Location.
    /// Use this event to add region-specific validation.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeCityCodeValidate(var RecRef: RecordRef; CityCode: Code[20]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after validating City Code.
    /// Use this event to auto-populate related fields or trigger workflows.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterCityCodeValidate(var RecRef: RecordRef; CityCode: Code[20])
    begin
    end;

    // ================================================================================================
    // UI MODULE EVENTS (Installation)
    // ================================================================================================

    /// <summary>
    /// Raised before per-company installation.
    /// Use this event to validate prerequisites or prepare configuration.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeInstallPerCompany(var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after per-company installation.
    /// Use this event to create extension-specific setup records.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterInstallPerCompany()
    begin
    end;

    /// <summary>
    /// Raised before per-database installation.
    /// Use this event to create shared configuration.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnBeforeInstallPerDatabase(var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after per-database installation.
    /// Use this event to initialize shared resources.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterInstallPerDatabase()
    begin
    end;
}
