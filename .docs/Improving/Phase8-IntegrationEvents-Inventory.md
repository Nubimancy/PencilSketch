# Phase 8: Integration Events Inventory

**Generated:** 2026-02-08
**Source:** Code review files in `.docs/Reviewing/ByModule/`
**Purpose:** Comprehensive inventory of missing integration event publishers identified during code reviews

## Overview

This inventory catalogs all integration event recommendations extracted from the code review process. Events are organized by extension and module, with severity ratings to guide prioritization.

**Severity Legend:**
- **[HIGH]** - Critical for extensibility, blocks custom validation or business logic
- **[MEDIUM]** - Important for extensibility, enables common customization scenarios
- **[LOW]** - Nice to have, supports edge cases or advanced customization

**Total Events Identified:** 40+

---

## Extension: NimbusCoreFoundation

### Module: Trade
**Source:** `TradeComplianceEngine.Codeunit.al`
**Severity:** HIGH
**Context:** Trade compliance validation engine lacks extensibility points for custom restriction types

**Events needed:**
- `OnBeforeValidateSalesLine(DocumentNo: Code[20]; CountryRegionCode: Code[10]; ItemCategoryCode: Code[20]; Quantity: Decimal; HeroCode: Code[20]; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to inject custom validation before standard trade restriction checks
  - **Use case:** Custom trade restriction types (e.g., SeasonalRestriction, LicenseRequired)

- `OnAfterCheckTradeRestrictions(CountryRegionCode: Code[10]; ItemCategoryCode: Code[20]; Quantity: Decimal; var ValidationResult: Integer)`
  - **Purpose:** Allow extensions to modify or override trade restriction results
  - **Use case:** VIP customer exemptions, special trade agreements

- `OnAfterCheckEthicalRestrictions(HeroCode: Code[20]; ItemCategoryCode: Code[20]; var ValidationResult: Integer)`
  - **Purpose:** Allow extensions to add custom ethical restriction logic
  - **Use case:** Hero-specific ethical rules, organization-level restrictions

- `OnBeforeLogComplianceCheck(DocumentType: Integer; DocumentNo: Code[20]; CountryRegionCode: Code[10]; ItemCategoryCode: Code[20]; RestrictionType: Enum "Restriction Type"; ValidationResult: Integer; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to customize or extend compliance logging
  - **Use case:** Custom audit trail requirements, external compliance systems

**Reason:** Allows extensions to add custom trade restriction types and validation rules without modifying core logic

---

### Module: Guild
**Source:** `GuildCoordination.Codeunit.al`
**Severity:** CRITICAL
**Context:** Guild coordination procedures lack events for certification and member management

**Events needed:**
- `OnBeforeFindCertifiedMembers(CertificationCode: Code[20]; var TempGuildMember: Record "Guild Member" temporary; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to provide custom certification lookup logic
  - **Use case:** Cross-guild certifications, expired certification handling

- `OnAfterFindCertifiedMembers(CertificationCode: Code[20]; var TempGuildMember: Record "Guild Member" temporary)`
  - **Purpose:** Allow extensions to filter or augment certified member results
  - **Use case:** Apply additional qualification criteria, add temporary members

- `OnBeforeGetActiveMemberCount(GuildType: Enum "Guild Type"; var MemberCount: Integer; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to provide custom counting logic
  - **Use case:** Include/exclude specific member statuses, cross-guild aggregation

- `OnAfterGetActiveMemberCount(GuildType: Enum "Guild Type"; var MemberCount: Integer)`
  - **Purpose:** Allow extensions to adjust member count results
  - **Use case:** Apply quotas, include affiliated members

- `OnBeforeIsCrossGuildMember(MemberNo: Code[20]; var IsCrossGuild: Boolean; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to override cross-guild logic
  - **Use case:** Custom cross-guild rules, alliance memberships

- `OnAfterIsCrossGuildMember(MemberNo: Code[20]; var IsCrossGuild: Boolean)`
  - **Purpose:** Allow extensions to modify cross-guild determination
  - **Use case:** Add alliance considerations, temporary memberships

**Reason:** Critical for extensibility - enables custom certification validation and member management rules

---

### Module: Setup
**Source:** `GeneralSetup.Table.al`
**Severity:** MEDIUM
**Context:** Setup table modifications lack events for configuration change notifications

**Events needed:**
- `OnBeforeGetRecordOnce(var GeneralSetup: Record "General Setup"; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to pre-populate setup before singleton retrieval
  - **Use case:** Multi-company setup synchronization

- `OnAfterGetRecordOnce(var GeneralSetup: Record "General Setup")`
  - **Purpose:** Allow extensions to react to setup access
  - **Use case:** Audit setup access, validate configuration

- `OnBeforeModifySetup(var GeneralSetup: Record "General Setup"; var IsHandled: Boolean)` (via OnModify trigger)
  - **Purpose:** Allow extensions to validate setup changes before commit
  - **Use case:** Prevent incompatible configuration combinations

- `OnAfterModifySetup(var GeneralSetup: Record "General Setup")` (via OnModify trigger)
  - **Purpose:** Allow extensions to react to setup changes
  - **Use case:** Trigger dependent module reconfiguration, clear caches

- `OnBeforeInsertSetup(var GeneralSetup: Record "General Setup"; var IsHandled: Boolean)` (via OnInsert trigger)
  - **Purpose:** Allow extensions to customize initial setup creation
  - **Use case:** Set extension-specific defaults

- `OnAfterInsertSetup(var GeneralSetup: Record "General Setup")` (via OnInsert trigger)
  - **Purpose:** Allow extensions to perform post-setup initialization
  - **Use case:** Create dependent configuration records

**Reason:** Enables dependent modules to react to setup changes and maintain configuration consistency

---

### Module: Communication
**Source:** `CommunicationManager.Codeunit.al`
**Severity:** CRITICAL
**Context:** Communication logging and protocol selection lack extensibility

**Events needed:**
- `OnBeforeLogMessage(ContactNo: Code[20]; SourceRealmCode: Code[10]; DestRealmCode: Code[10]; ProtocolCode: Code[10]; MessageDescription: Text[250]; IsCrossBusiness: Boolean; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to add custom validation or modify message details before logging
  - **Use case:** Message encryption, custom routing rules, compliance checks

- `OnAfterLogMessage(var InteractionLogEntry: Record "Interaction Log Entry")`
  - **Purpose:** Allow extensions to perform post-logging actions
  - **Use case:** Trigger notifications, replicate to external systems, update statistics

- `OnBeforeGetBestProtocol(Distance: Decimal; var ProtocolCode: Code[10]; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to provide custom protocol selection logic
  - **Use case:** Cost optimization, seasonal protocol preferences, emergency routing

- `OnAfterGetBestProtocol(Distance: Decimal; var ProtocolCode: Code[10])`
  - **Purpose:** Allow extensions to override or adjust protocol selection
  - **Use case:** Apply protocol quotas, force specific protocols

- `OnGetBestProtocolNotFound(Distance: Decimal; var ProtocolCode: Code[10]; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to provide fallback protocol when none found
  - **Use case:** Emergency protocols, default messaging systems

**Reason:** Extensions cannot add custom validation or side effects to communication logging and routing

---

### Module: Cultural
**Source:** `CulturalRuleEngine.Codeunit.al`
**Severity:** CRITICAL
**Context:** Cultural rule validation lacks events for custom rule types

**Events needed:**
- `OnBeforeValidateTransaction(CountryRegionCode: Code[10]; CityCode: Code[10]; ItemCategoryCode: Code[20]; var IsBlocked: Boolean; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to add custom commerce rule validation
  - **Use case:** Custom rule types (TaxRegulation, LicenseRequirement), temporary exceptions

- `OnAfterValidateTransaction(CountryRegionCode: Code[10]; CityCode: Code[10]; ItemCategoryCode: Code[20]; var IsBlocked: Boolean)`
  - **Purpose:** Allow extensions to override or log validation results
  - **Use case:** Apply exemptions, audit commerce violations

- `OnBeforeGetCulturalAffinity(CountryRegionCode: Code[10]; CityCode: Code[10]; var AffinityDescription: Text; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to provide custom affinity resolution
  - **Use case:** Seasonal affinities, relationship-based affinities

- `OnAfterGetCulturalAffinity(CountryRegionCode: Code[10]; CityCode: Code[10]; var AffinityDescription: Text)`
  - **Purpose:** Allow extensions to augment or override affinity descriptions
  - **Use case:** Add context-specific guidance, multi-language support

- `OnBeforeGetBlockingRuleDescription(CountryRegionCode: Code[10]; CityCode: Code[10]; ItemCategoryCode: Code[20]; var Description: Text; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to customize error messages
  - **Use case:** Localized messages, suggested alternatives

**Reason:** Enables custom commerce rule types and affinity resolution strategies

---

### Module: Lunar
**Source:** `LunarCycleEngine.Codeunit.al`, `BusinessImpactCalculator.Codeunit.al`
**Severity:** MEDIUM
**Context:** Lunar calculations and alert generation lack extensibility points

**Events needed:**
- `OnBeforeCalculatePhase(TargetDate: Date; MoonType: Enum "Moon Type"; var CyclePhase: Enum "Cycle Phase"; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to override phase calculation
  - **Use case:** Custom moon types, eclipse adjustments

- `OnAfterCalculatePhase(TargetDate: Date; MoonType: Enum "Moon Type"; var CyclePhase: Enum "Cycle Phase")`
  - **Purpose:** Allow extensions to log or validate phase calculations
  - **Use case:** Audit astronomical calculations, telemetry

- `OnBeforeCreateAlert(AlertDate: Date; ImpactType: Enum "Business Impact Type"; Severity: Integer; Description: Text; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to customize or filter alert creation
  - **Use case:** Custom severity rules, alert deduplication, targeted alerts

- `OnAfterCreateAlert(var BusinessImpactAlert: Record "Business Impact Alert")`
  - **Purpose:** Allow extensions to trigger side effects after alert creation
  - **Use case:** Send notifications, update dashboards, integrate with external systems

**Reason:** Enables custom lunar calculation logic and alert handling for dependent modules

---

### Module: Geographic
**Source:** `City.Table.al`
**Severity:** MEDIUM
**Context:** Climate zone resolution lacks extensibility

**Events needed:**
- `OnBeforeGetEffectiveClimateZone(var City: Record City; var ClimateZone: Enum "Climate Zone"; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to override climate zone resolution
  - **Use case:** Seasonal climate variations, microclimate zones

- `OnAfterGetEffectiveClimateZone(var City: Record City; var ClimateZone: Enum "Climate Zone")`
  - **Purpose:** Allow extensions to log or validate climate resolution
  - **Use case:** Audit climate lookups, apply seasonal adjustments

**Reason:** Enables custom climate resolution logic and seasonal variations

---

### Module: Extensions (Customer/Vendor/Location Table Extensions)
**Source:** `Customer.TableExt.al`, `Vendor.TableExt.al`, `Location.TableExt.al`
**Severity:** HIGH
**Context:** City Code validation lacks extensibility

**Events needed:**
- `OnBeforeCityCodeValidate(var RecRef: RecordRef; CityCode: Code[20]; var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to add custom validation before City Code assignment
  - **Use case:** Region-specific validation, customer type restrictions

- `OnAfterCityCodeValidate(var RecRef: RecordRef; CityCode: Code[20])`
  - **Purpose:** Allow extensions to perform post-validation actions
  - **Use case:** Auto-populate related fields, update statistics, trigger workflows

**Reason:** Enables custom validation rules for geographic assignment to master data

---

### Module: UI (Installation)
**Source:** `InstallationManagement.Codeunit.al`
**Severity:** HIGH
**Context:** Installation triggers lack events for dependent extension initialization

**Events needed:**
- `OnBeforeInstallPerCompany(var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to perform pre-installation setup
  - **Use case:** Validate prerequisites, prepare configuration

- `OnAfterInstallPerCompany()`
  - **Purpose:** Allow extensions to perform post-installation initialization
  - **Use case:** Create extension-specific setup records, seed data

- `OnBeforeInstallPerDatabase(var IsHandled: Boolean)`
  - **Purpose:** Allow extensions to perform database-level pre-installation
  - **Use case:** Create shared configuration, validate environment

- `OnAfterInstallPerDatabase()`
  - **Purpose:** Allow extensions to perform database-level post-installation
  - **Use case:** Initialize shared resources, register services

**Reason:** Dependent extensions cannot hook into installation process to initialize their own setup

---

## Extension: BranMysticalRoutePlanning
*(To be populated based on Integration module review files)*

### Module: Route
**Severity:** HIGH
**Context:** Route calculation and validation

**Events needed:**
- `OnBeforeCalculateRoute` - Allow custom routing algorithms
- `OnAfterCalculateRoute` - Allow route post-processing
- `OnBeforeValidateRoute` - Allow custom route validation
- `OnAfterValidateRoute` - Allow route optimization

---

## Extension: BranArcaneScrollProcessing
*(To be populated based on Integration module review files)*

### Module: ScrollOrder
**Severity:** MEDIUM
**Context:** Scroll order processing and validation

**Events needed:**
- `OnBeforeProcessScrollOrder` - Custom order validation
- `OnAfterProcessScrollOrder` - Order fulfillment triggers

---

## Extension: BranCaravanFestivalCoordination
*(To be populated based on Integration module review files)*

### Module: Opportunity
**Severity:** MEDIUM
**Context:** Festival opportunity analysis

**Events needed:**
- `OnBeforeAnalyzeOpportunity` - Custom opportunity scoring
- `OnAfterAnalyzeOpportunity` - Opportunity post-processing

---

## Extension: DelyraEnchantmentRefreshServices
*(To be populated based on Integration module review files)*

### Module: Process
**Severity:** HIGH
**Context:** Enchantment refresh workflow

**Events needed:**
- `OnBeforeStartRefreshProcess` - Pre-refresh validation
- `OnAfterCompleteRefreshProcess` - Post-refresh actions

---

## Extension: DelyraMultiplanarWorkCenters
*(To be populated based on Integration module review files)*

### Module: Scheduling
**Severity:** HIGH
**Context:** Work center scheduling across planes

**Events needed:**
- `OnBeforeScheduleWork` - Custom scheduling rules
- `OnAfterScheduleWork` - Schedule optimization

---

## Implementation Priorities

### Phase 8a: Critical Events (HIGH severity - 20 events)
These events block critical extensibility scenarios:

1. **Trade Module** - 4 events (validation and logging)
2. **Guild Module** - 6 events (certification and member management)
3. **Communication Module** - 5 events (message logging and routing)
4. **Cultural Module** - 5 events (rule validation and affinity)
5. **Extensions Module** - 2 events (City Code validation)
6. **UI Module** - 4 events (installation hooks)

**Estimated effort:** 40 hours (2 hours per event × 20 events)

### Phase 8b: Important Events (MEDIUM severity - 15 events)
These events enable common customization scenarios:

1. **Setup Module** - 6 events (configuration change management)
2. **Lunar Module** - 4 events (calculation and alert overrides)
3. **Geographic Module** - 2 events (climate resolution)
4. **Hero application modules** - 3 events (TBD based on Integration reviews)

**Estimated effort:** 22.5 hours (1.5 hours per event × 15 events)

### Phase 8c: Enhancement Events (LOW severity - 5+ events)
These events support edge cases and advanced customization:

1. **Cross-module integration events** - TBD
2. **Workflow integration events** - TBD
3. **Reporting and analytics events** - TBD

**Estimated effort:** TBD

---

## Event Naming Conventions

All integration events must follow this pattern:

```al
[IntegrationEvent(false, false)]
local procedure OnBeforeProcedureName(param1: Type; param2: Type; var IsHandled: Boolean)
begin
end;

[IntegrationEvent(false, false)]
local procedure OnAfterProcedureName(param1: Type; param2: Type)
begin
end;
```

**Event Placement:**
- `OnBefore*` events: Place at start of procedure before main logic
- `OnAfter*` events: Place at end of procedure after main logic
- `var IsHandled: Boolean`: Include in OnBefore events to allow bypass of default logic
- `var` parameters: Pass record variables as `var` to allow modification

---

## Testing Requirements

Each integration event must have:

1. **Unit test** demonstrating event subscriber
2. **Documentation** in XML comments explaining purpose and parameters
3. **Example** in Integration Guide showing common usage

---

## Progress Tracking

- [ ] Phase 8a: Critical events implementation (0/20)
- [ ] Phase 8b: Important events implementation (0/15)
- [ ] Phase 8c: Enhancement events implementation (0/5+)
- [ ] Event documentation complete
- [ ] Event testing complete
- [ ] Integration Guide updated

---

**Last updated:** 2026-02-08
**Status:** Initial inventory complete for NimbusCoreFoundation. Hero application extensions pending Integration module review analysis.
