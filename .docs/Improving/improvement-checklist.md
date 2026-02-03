# Nubimancy Code Improvement Checklist

*Strategic groupings of improvements organized by impact and automation potential*

---

## 🚨 Phase 1: Critical Security Foundation (Required for Certification)

### Goal: Unblock AppSource certification process
**Estimated Effort:** 10-15 hours
**Automation Potential:** 80% mechanical

- [ ] **Security-001:** Add DataClassification to ALL fields (800+ violations)
  - Status: Not Started
  - Type: Mechanical
  - Script: Can automate with pattern: `field(\d+; .*)` → add `DataClassification = ToBeClassified;`
  - Files Affected: 100+ tables across all extensions
  - **BLOCKER for AppSource submission**

- [ ] **Security-002:** Create skeleton permission sets (20 extensions)
  - Status: Not Started
  - Type: Semi-Automated (agent generates, human reviews)
  - One PermissionSet.xml per extension minimum
  - Files Affected: Create 20 new XML files
  - **BLOCKER for AppSource submission**

- [ ] **Security-003:** Review and assign proper DataClassification levels
  - Status: Blocked by Security-001
  - Type: Requires Human Decision
  - After mechanical ToBeClassified, classify each field properly:
    - CustomerContent (most business data)
    - EndUserIdentifiableInformation (user/contact info)
    - CompanyConfidential (sensitive business data)
  - Files Affected: 800+ fields across all tables

---

## ⚡ Phase 2: Performance Quick Wins (High Impact, Low Risk)

### Goal: Eliminate performance anti-patterns
**Estimated Effort:** 15-20 hours
**Automation Potential:** 60% mechanical, 40% requires analysis

- [ ] **Performance-001:** Add SetLoadFields before ALL queries (300+ violations)
  - Status: Not Started
  - Type: Semi-Automated (requires field usage analysis)
  - Pattern: Before `.FindSet()`, `.Find()`, `.Get()` calls
  - Analyze subsequent code to determine which fields are used
  - Files Affected: 85+ files across all modules

- [ ] **Performance-002:** Add SIFT indexes for aggregations
  - Status: Not Started
  - Type: Requires Analysis
  - Find all `Count`, `Sum`, `CalcFields` usage
  - Add `SumIndexFields` to table keys
  - Files Affected: ~40 tables

- [ ] **Performance-003:** Optimize inefficient loops
  - Status: Not Started
  - Type: Requires Analysis & Refactoring
  - Known issues:
    - NimbusCoreFoundation/Lunar: O(N) conjunction detection → Use mathematical LCM
    - NimbusExhibition/Facility: O(N*M*P) nested loops
    - RiniDimensionalTournamentBrackets/Match: Repeated Get() calls in loops
  - Files Affected: ~20 codeunits

- [ ] **Performance-004:** Cache repeated calculations
  - Status: Not Started
  - Type: Refactoring
  - Look for repeated function calls in loops
  - Cache results in local variables
  - Files Affected: ~30 codeunits

---

## 🔨 Phase 3: Error Handling Modernization (User Experience)

### Goal: Modern error patterns with better UX
**Estimated Effort:** 20-30 hours
**Automation Potential:** 70% mechanical

- [ ] **ErrorHandling-001:** Convert ALL Error() calls to ErrorInfo (500+ violations)
  - Status: Not Started
  - Type: Semi-Automated
  - Pattern:
    ```al
    // Before: Error('Message %1', Param);
    // After: Error(MessageErr, Param);
    //        with: MessageErr: Label 'Message %1', Comment='%1 = description';
    ```
  - Files Affected: 108 modules (nearly every file)

- [ ] **ErrorHandling-002:** Add suggested actions to errors
  - Status: Blocked by ErrorHandling-001
  - Type: Requires Design
  - Add `ErrorInfo.AddAction()` for contextual help
  - Example: "City not found" → "Open City List" action
  - Files Affected: High-priority error scenarios (~100 locations)

- [ ] **ErrorHandling-003:** Add validation triggers
  - Status: Not Started
  - Type: Requires Business Logic Understanding
  - Missing OnValidate triggers (80/108 modules)
  - Add field-level validation
  - Files Affected: ~200 table fields

---

## 🎯 Phase 4: Data Model Decisions (Architecture)

### Goal: Complete unresolved architectural decisions
**Estimated Effort:** 40-60 hours
**Automation Potential:** 0% (all decisions)

### Decision Session 1: Text-to-Enum Conversions

- [ ] **DataModel-001:** NimbusExhibition Setup - Patron Classification
  - Status: Decision Required
  - Current: Text field with hardcoded 'Platinum'/'Gold'/'Silver'
  - Options:
    1. Create PatronClassification enum
    2. Use existing tier system from another module
  - Impacts: NimbusExhibition/CRM, NimbusExhibition/Setup
  - **CRITICAL: Fixes magic number thresholds**

- [ ] **DataModel-002:** Convert all Options to Extensible Enums (40+ violations)
  - Status: Decision Required
  - List all Option fields across extensions
  - Design enum for each
  - Ensure Extensible = true for PTE compatibility
  - Files Affected: ~40 tables

### Decision Session 2: Setup Table Designs

- [ ] **DataModel-003:** NimbusExhibition Broadcasting Setup
  - Status: Decision Required
  - Needs: 9 hardcoded thresholds (commentary timing, promotion rules)
  - Design: Broadcasting Setup table structure
  - Files Affected: RiniMultiRealmSportsBroadcasting/Narrative

- [ ] **DataModel-004:** Route Difficulty Configuration
  - Status: Decision Required
  - Issue: Dual difficulty systems (Route.Difficulty field vs Geographic Difficulty Engine)
  - Decision: Standardize on one approach
  - Files Affected: NimbusSupply/Route, BranMysticalRoutePlanning

- [ ] **DataModel-005:** NimbusManufacturing General Setup
  - Status: Decision Required
  - Issue: Setup table exists but unused by any module
  - Decision: Populate with quality thresholds, deposit percentages
  - Files Affected: NimbusManufacturing/Production, Quality, CustomOrder

### Decision Session 3: Missing Tables

- [ ] **DataModel-006:** Guild Member Certification Table
  - Status: Decision Required
  - Issue: FindCertifiedMembers ignores CertificationCode parameter
  - Root Cause: Missing GuildMemberCertification junction table
  - Design: Create proper many-to-many relationship
  - Files Affected: NimbusCoreFoundation/Guild

- [ ] **DataModel-007:** Task Template Table
  - Status: Decision Required
  - Issue: Project Task has TemplateCode field but no template table
  - Design: Create Task Template table and usage logic
  - Files Affected: NimbusExhibition/Project

---

## 📛 Phase 5: Naming Refactoring (BREAKING CHANGES)

### Goal: Standards compliance in one breaking change
**Estimated Effort:** 200-300 hours
**Automation Potential:** 40% (with AL Language rename refactoring)

**⚠️ WARNING: This is a MASSIVE breaking change. Plan carefully!**

- [ ] **Naming-001:** Remove spaces from ALL object names (108+ violations)
  - Status: Not Started
  - Type: BREAKING - Requires comprehensive refactoring
  - Pattern: `table 80001 "Guild Member"` → `table 80001 GuildMember`
  - Strategy: Use AL Language extension "Rename Symbol" feature
  - Files Affected: 100+ objects
  - **Recommend: One big PR, full regression testing**

- [ ] **Naming-002:** Remove spaces from ALL field names (500+ violations)
  - Status: Blocked by Naming-001
  - Type: BREAKING - Requires comprehensive refactoring
  - Pattern: `field(1; "City Code")` → `field(1; CityCode)`
  - Files Affected: 100+ tables
  - **Do together with Naming-001**

- [ ] **Naming-003:** Add NIM prefix to AppSource extension fields (50+ violations)
  - Status: Blocked by Naming-001
  - Type: BREAKING - But good architectural practice
  - Pattern: On table extensions, `field(80001; CityCode)` → `field(80001; NIMCityCode)`
  - Files Affected: NimbusCoreFoundation/Extensions module

- [ ] **Naming-004:** Add PTE prefix to PTE extension fields (30+ violations)
  - Status: Blocked by Naming-001
  - Type: BREAKING
  - Pattern: `field(50001; RouteCode)` → `field(50001; PTERouteCode)`
  - Files Affected: 16 PTE extensions

- [ ] **Naming-005:** Fix file naming to ObjectName.ObjectType.al (20+ violations)
  - Status: Not Started
  - Type: Non-breaking but important
  - Known issues:
    - NimbusSupply/Warehouse: Uses Tab/Cod/Pag prefixes
    - NimbusManufacturing: Inconsistent naming
  - Files Affected: ~20 files need renaming

---

## 🔌 Phase 6: Extensibility & Events (Enable PTEs)

### Goal: Make everything extensible
**Estimated Effort:** 30-40 hours
**Automation Potential:** 50% mechanical, 50% design

### Mechanical Fixes

- [ ] **Extensibility-001:** Make ALL enums Extensible (50+ violations)
  - Status: Not Started
  - Type: Mechanical
  - Add `Extensible = true;` to all enum declarations
  - Files Affected: 50+ enum files
  - **Simple 2-minute fix per file**

- [ ] **Extensibility-002:** Add Label to ALL user-facing strings (600+ violations)
  - Status: Not Started
  - Type: Semi-Automated
  - Pattern:
    ```al
    // Before: Message('City %1 created', CityCode);
    // After: Message(CityCreatedMsg, CityCode);
    //        CityCreatedMsg: Label 'City %1 created', Comment='%1 = City Code';
    ```
  - Files Affected: 100+ files
  - **Required for translation support**

### Design Required

- [ ] **Extensibility-003:** Add integration events to business logic (95/108 modules)
  - Status: Not Started
  - Type: Requires Design
  - Identify key business procedures
  - Add OnBefore/OnAfter event publishers
  - Pattern:
    ```al
    procedure ProcessOrder(OrderNo: Code[20])
    begin
        OnBeforeProcessOrder(OrderNo);
        // logic
        OnAfterProcessOrder(OrderNo);
    end;
    ```
  - Files Affected: ~200 codeunits

- [ ] **Extensibility-004:** Create interface contracts
  - Status: Not Started
  - Type: Architectural Design
  - Identify good interface candidates
  - Design contract signatures
  - Files Affected: TBD based on design

---

## 🎨 Phase 7: UX Polish (User Experience)

### Goal: Professional, helpful user interface
**Estimated Effort:** 20-30 hours
**Automation Potential:** 60% mechanical

- [ ] **UX-001:** Add AboutTitle and AboutText to ALL pages (90/108 modules)
  - Status: Not Started
  - Type: Semi-Automated (agent generates, human reviews)
  - Every List/Card/Document page needs context
  - Pattern:
    ```al
    AboutTitle = 'About Cities';
    AboutText = 'Manage realm cities with geographic and climate data...';
    ```
  - Files Affected: ~150 pages

- [ ] **UX-002:** Promote key fields (75/108 modules)
  - Status: Not Started
  - Type: Requires UX Understanding
  - Mark important fields with `Importance = Promoted`
  - Files Affected: ~100 pages

- [ ] **UX-003:** Promote key actions (75/108 modules)
  - Status: Not Started
  - Type: Requires UX Understanding
  - Add promoted action categories
  - Files Affected: ~100 pages

- [ ] **UX-004:** Add helpful FactBoxes
  - Status: Not Started
  - Type: Requires Design
  - Related data panels on Card pages
  - Files Affected: ~50 Card pages

- [ ] **UX-005:** Add DrillDown triggers (missing in many pages)
  - Status: Not Started
  - Type: Semi-Automated
  - Enable click-through navigation
  - Files Affected: ~60 pages

---

## 📝 Phase 8: Sustainability & Documentation

### Goal: Maintainable, documented codebase
**Estimated Effort:** 40-50 hours
**Automation Potential:** 30% mechanical, 70% requires thought

### Mechanical Fixes

- [ ] **Sustainability-001:** Remove redundant ToolTips (75/108 modules)
  - Status: Not Started
  - Type: Mechanical
  - Remove page field ToolTips that duplicate table field ToolTips
  - Files Affected: ~100 pages
  - **Quick cleanup**

- [ ] **Sustainability-002:** Add XML documentation to public procedures
  - Status: Not Started
  - Type: Requires Understanding Code Intent
  - Use `/// <summary>` tags
  - Document parameters and return values
  - Files Affected: ~500 procedures

- [ ] **Sustainability-003:** Add inline code comments for complex logic
  - Status: Not Started
  - Type: Requires Understanding
  - Explain "why" not "what"
  - Focus on business logic
  - Files Affected: ~200 procedures

---

## 🐛 Critical Bug Fixes (Must Fix Before Production)

### Blocking Production Use

- [ ] **CRITICAL-001:** RiniDimensionalTournamentBrackets - Incomplete bracket generation
  - Module: Structure
  - Issue: GenerateBracket incomplete - breaks Match module integration
  - Severity: CRITICAL
  - Files: BracketGenerator.Codeunit.al

- [ ] **CRITICAL-002:** NimbusExhibition Event - Missing 'Donation' enum value
  - Module: Event
  - Issue: CRMManager references 'Donation' but InteractionType enum doesn't have it
  - Severity: CRITICAL (runtime error)
  - Files: InteractionType.Enum.al

- [ ] **CRITICAL-003:** NimbusManufacturing Quality - Enum value mismatch
  - Module: Quality
  - Issue: QualityCheck references non-existent enum values
  - Severity: CRITICAL (runtime error)
  - Files: QualityInspection.Table.al

- [ ] **CRITICAL-004:** NimbusCoreFoundation Guild - FindCertifiedMembers ignores parameter
  - Module: Guild
  - Issue: Returns ALL members instead of filtering by certification
  - Severity: HIGH (incorrect business logic)
  - Files: GuildCoordination.Codeunit.al

- [ ] **CRITICAL-005:** NimbusExhibition Facility - CheckBookingConflict missing time validation
  - Module: Facility
  - Issue: Only checks date, allows overlapping time bookings
  - Severity: HIGH (data integrity)
  - Files: ResourceBooking.Codeunit.al

- [ ] **CRITICAL-006:** NimbusSupply Route - Route-Transfer validation gap
  - Module: Route, Logistics
  - Issue: Route can be deleted while referenced by active transfers
  - Severity: HIGH (orphaned data)
  - Files: Route.Table.al

---

## 📊 Progress Tracking

**Overall Completion:** 0% (0 of 9 phases complete)

| Phase | Items | Completed | Blocked | In Progress | Not Started |
|-------|-------|-----------|---------|-------------|-------------|
| 1. Security | 3 | 0 | 0 | 0 | 3 |
| 2. Performance | 4 | 0 | 0 | 0 | 4 |
| 3. Error Handling | 3 | 0 | 0 | 0 | 3 |
| 4. Data Model | 7 | 0 | 0 | 0 | 7 |
| 5. Naming | 5 | 0 | 0 | 0 | 5 |
| 6. Extensibility | 4 | 0 | 0 | 0 | 4 |
| 7. UX | 5 | 0 | 0 | 0 | 5 |
| 8. Sustainability | 3 | 0 | 0 | 0 | 3 |
| **Critical Bugs** | **6** | **0** | **0** | **0** | **6** |
| **TOTAL** | **40** | **0** | **0** | **0** | **40** |

---

## Next Actions

1. Run `Get-ImprovementProgress.ps1` to see current state
2. Start with **Critical Bug Fixes** (6 items) - These block production
3. Then **Phase 1: Security** (required for AppSource certification)
4. Then **Phase 2: Performance** (high value, low risk)

---

*Last Updated: 2026-02-03*
*Auto-generated from review findings in `.docs/Reviewing/`*
