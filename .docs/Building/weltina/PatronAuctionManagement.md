# Weltina's Patron Auction Management - Extension Feature Spec

- **Object Range:** 57,000-57,799
- **Dependencies:** Nimbus Core Foundation, Nimbus Exhibition, Advanced Creature Care Protocols PTE
- **Purpose:** Multi-tier patron funding, ethical component auctions with provenance tracking, and sustainability quota enforcement

## Features

### Patron Funding Management
- Multi-tier patronage levels with defined benefits and recognition
- Pledge and installment payment tracking
- Named conservation program sponsorship (patron sponsors specific species or habitat)
- Impact reporting: what the patron's funding achieved
- Patron event management (exclusive tours, research briefings, annual gatherings)
- Renewal management and patron lifecycle tracking
- Cross-realm patron coordination

### Auction Management
- Auction lot creation from harvested component inventory
- Provenance documentation: species, creature, collection date, method, sustainability certification
- Bidder registration and qualification (verify legitimate buyers, block charlatans)
- Auction execution: opening bids, increments, time limits, reserve prices
- Settlement processing: payment, component transfer, provenance to buyer
- Standing order management for institutional buyers
- Authentication integration with Delyra's Art of Facts

### Sustainability Enforcement
- Per-species, per-period harvesting quota definitions
- Real-time quota tracking during harvesting operations
- Hard limits preventing over-harvesting
- Quota adjustment workflows based on creature health data
- Sustainability certification generation per batch
- Compliance reporting for patrons, regulators, stakeholders
- Historical quota vs. actual tracking
- Ethical restriction overlay integrated with Nimbus Core trade compliance engine

## Objects

### Tables
- PatronagePledge - Funding commitments with payment terms (extends standard payment tracking)
- ConservationSponsorship - Named programs linked to patrons
- ImpactReport - Generated reports linking funding to outcomes
- AuctionEvent - Auction sessions with dates, rules, lots
- AuctionLot - Individual lots with provenance and reserve pricing
- AuctionBid - Bid history per lot
- HarvestingQuota - Per-species, per-period sustainability limits
- HarvestingLog - Actual harvesting records against quotas
- ComponentProvenance - Chain of custody from creature to buyer
- PatronageTier - Tier definitions with benefits and criteria

### Table Extensions (Using BC Native Tables)
- Customer (BC 18) - Extend for patron profiles with tier, funding history, conservation preferences, recognition level
- Contact (BC 5050) - Extend for bidder registration, qualification status, cross-realm patron coordination

### Enums
- PatronageLevel - Bronze, Silver, Gold, Platinum, Founding
- AuctionStatus - Planning, Open, Active, Closed, Settled
- BidStatus - Active, Outbid, Won, Withdrawn
- QuotaStatus - WithinLimits, NearLimit, AtLimit, Exceeded
- ProvenanceStatus - Documented, Certified, Transferred

### Table Extensions
- SalesHeaderExt - Add auction reference, provenance documentation
- CreatureProfileExt (Creature Care PTE) - Add harvesting history, sustainability status

### Pages
- PatronManagementDashboard (Page) - Patron overview, engagement, renewal status
- PatronProfileCard (Card) - Individual patron detail
- PatronageTierSetup (List) - Tier definitions, benefits, criteria
- AuctionPlanningWorkspace (Page) - Create events, define lots, set reserves
- AuctionExecutionConsole (Page) - Real-time bidding management
- AuctionLotList (List) - Browse auction lots
- SustainabilityQuotaManagement (Page) - Define and monitor harvesting limits
- ComponentProvenanceViewer (Page) - Trace component from creature to buyer
- ImpactReportGenerator (Page) - Create patron-facing conservation reports
- HarvestingLogList (List) - Browse harvesting records

### Codeunits
- PatronImpactCalculator - Aggregate conservation outcomes per patron funding
- AuctionSettlementProcessor - Handle payment, transfer, and documentation
- SustainabilityQuotaEnforcer - Validate harvesting against limits
- ProvenanceChainBuilder - Assemble full provenance documentation

## Implementation Sequence

This PTE extends Nimbus Core, Nimbus Exhibition, and Advanced Creature Care Protocols. Build after those foundations are complete.

### Build Order
1. **Phase 1 - Patronage Foundation**
   - Enum definitions (PatronageLevel, AuctionStatus, BidStatus, QuotaStatus, ProvenanceStatus)
   - Customer (BC 18) extension for patron profiles with tier, funding history
   - Contact (BC 5050) extension for bidder registration
   - PatronageTier, PatronagePledge, ConservationSponsorship tables
   - PatronManagementDashboard, PatronProfileCard, PatronageTierSetup pages

2. **Phase 2 - Sustainability Quota System**
   - HarvestingQuota, HarvestingLog tables
   - SustainabilityQuotaEnforcer codeunit
   - Integration with Creature Care PTE for creature health data
   - SustainabilityQuotaManagement, HarvestingLogList pages

3. **Phase 3 - Auction Management Core**
   - AuctionEvent, AuctionLot, AuctionBid tables
   - ComponentProvenance table
   - ProvenanceChainBuilder codeunit
   - AuctionPlanningWorkspace, AuctionLotList pages

4. **Phase 4 - Auction Execution**
   - AuctionExecutionConsole page
   - AuctionSettlementProcessor codeunit
   - Integration with BC SalesHeader (BC 36) for settlement processing
   - ComponentProvenanceViewer page

5. **Phase 5 - Impact Reporting**
   - ImpactReport table
   - PatronImpactCalculator codeunit
   - ImpactReportGenerator page
   - Cross-PTE data aggregation from Creature Care and Multi-Habitat

6. **Phase 6 - Trade Compliance Integration**
   - Integration with Nimbus Core Trade Compliance Engine for ethical restrictions
   - Delyra's Art of Facts authentication partnership
   - Standing order management for institutional buyers

### Dependencies Before Starting
- Nimbus Core Phase 1-3 complete (City Registry, Communication Hub, Trade Compliance Engine)
- Nimbus Exhibition complete (Event management, CRM)
- Advanced Creature Care Protocols Phase 1-3 complete (Species profiles, creature health data)

### Enables These Features
- Multi-Habitat Management PTE Phase 3 (uses auction provenance for educational content)
- Cross-realm patron coordination with Nimbus Core Communication Hub

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 57,000-57,799
- [ ] Customer (BC 18) extended for patron profiles (not custom patron table)
- [ ] Contact (BC 5050) extended for bidder registration and qualification
- [ ] SalesHeader (BC 36) extension for auction settlement processing
- [ ] Table relations: AuctionLot → AuctionEvent, AuctionBid → AuctionLot, ComponentProvenance → HarvestingLog
- [ ] HarvestingQuota has proper per-species, per-period key design

### Business Logic Quality
- [ ] SustainabilityQuotaEnforcer validates harvesting in real-time (blocks over-quota harvesting)
- [ ] PatronImpactCalculator aggregates conservation outcomes across Creature Care and Multi-Habitat PTEs
- [ ] AuctionSettlementProcessor handles payment, component transfer, and provenance documentation atomically
- [ ] ProvenanceChainBuilder traces component from creature to buyer through full chain of custody
- [ ] Quota adjustment workflows use creature health data from Creature Care PTE
- [ ] Ethical restriction overlay integrates with Nimbus Core Trade Compliance Engine

### Integration Quality
- [ ] Uses Nimbus Core Trade Compliance Engine for ethical restriction enforcement
- [ ] Uses Nimbus Core Communication Hub for patron communications and cross-realm coordination
- [ ] Uses Nimbus Exhibition Event Management for auctions and patron events
- [ ] Uses Advanced Creature Care creature health data for quota adjustments
- [ ] Extends Customer (BC 18) and Contact (BC 5050), not custom patron tables
- [ ] Provenance data available to Delyra's Art of Facts for authentication

### UI Quality
- [ ] ApplicationArea = 'Nubimancy-Conservation' for Weltina-specific features
- [ ] PatronManagementDashboard shows patron tiers, engagement status, renewal tracking
- [ ] AuctionExecutionConsole provides real-time bidding view with lot provenance
- [ ] SustainabilityQuotaManagement displays per-species quota usage with visual indicators
- [ ] ImpactReportGenerator creates patron-facing conservation reports with funding outcomes
- [ ] ComponentProvenanceViewer traces full chain of custody from creature to buyer

### Code Quality
- [ ] Quota enforcement logic documented with species-specific examples
- [ ] Auction settlement process documented with payment, transfer, and provenance steps
- [ ] Impact calculation formulas explained (funding → conservation outcomes mapping)
- [ ] Provenance chain assembly logic handles multi-creature component batches
- [ ] Error messages reference specific quota violations ("Harvesting quota exceeded for Phoenix feathers: 10/8 used in current period")

### Testing Readiness
- [ ] Test scenarios for quota enforcement with real-time blocking
- [ ] Test scenarios for auction settlement with provenance documentation
- [ ] Test scenarios for impact reporting across multiple conservation programs
- [ ] Sample data: 20+ patrons, 5+ auction events, 30+ lots, 10+ species with quotas

## Integration Dependency Visualization

```
Weltina's Patron Auction Management (57,000-57,799)
│
├── Depends On: Nimbus Core Foundation
│   ├── City Registry → Used for: Cross-realm patron coordination, institutional buyer locations
│   ├── Communication Hub → Used for: Patron communications, bidder notifications, impact reporting
│   ├── Trade Compliance Engine → Used for: Ethical restriction overlay, prohibited component enforcement
│   └── Cultural Commerce Rules → Used for: Realm-specific component trade regulations
│
├── Depends On: Nimbus Exhibition (82,000-82,799)
│   ├── Event Management → Used for: Auction events, patron gatherings, exclusive tours
│   ├── CRM → Extended for: Patron relationship tracking, engagement history
│   └── Project Management → Used for: Conservation program tracking, sponsorship alignment
│
├── Depends On: Advanced Creature Care Protocols (56,000-56,799)
│   ├── Creature Health Data → Used for: Sustainability quota adjustments, harvesting eligibility
│   ├── Species Profiles → Used for: Component provenance documentation, conservation priority
│   └── Harvesting History → Feeds back to: Creature health monitoring, lifecycle tracking
│
├── Extends BC Native Tables
│   ├── Customer (BC 18) → Patron profiles: tier, funding history, conservation preferences, recognition level
│   ├── Contact (BC 5050) → Bidder registration, qualification status, cross-realm coordination
│   └── SalesHeader (BC 36) → Auction settlement: lot reference, provenance documentation
│
├── Consumed By: Multi-Habitat Management (58,000-58,799)
│   └── Auction provenance enriches educational content, Warden mission data provides component context
│
├── Coordinates With: Delyra's Art of Facts (60,000-60,799)
│   └── Component authentication partnership, provenance verification, magical signature validation
│
└── Cross-PTE Integration
    ├── Creature Care: Health data informs quotas, patron-sponsored creatures have harvesting restrictions
    └── Multi-Habitat: Educational impact data feeds patron reporting, Warden field data provides provenance
```

## Test Scenarios

### Scenario 1: Sustainability Quota Real-Time Enforcement
**Given:** Species "Phoenix" has harvesting quota = 8 feathers per month for current period
**And:** HarvestingLog shows 7 Phoenix feathers already harvested this month
**When:** User attempts to create HarvestingLog entry for 2 more Phoenix feathers
**Then:** System blocks harvesting with error "Harvesting quota exceeded for Phoenix feathers: 9/8 in current period (Month ending 2025-02-28)"
**And:** System suggests: "Quota resets in 5 days. Schedule harvesting for next period or request quota adjustment."

**Given:** Same quota, 6 feathers harvested
**When:** User creates HarvestingLog for 1 feather (total = 7)
**Then:** System allows harvesting and displays warning "Quota status: NearLimit (7/8 used). 1 feather remaining in current period."

### Scenario 2: Quota Adjustment Based on Creature Health Data
**Given:** Species "Storm Eagle" has standard quota = 10 talons per month
**And:** HealthMonitoringDashboard (from Creature Care PTE) shows Storm Eagle population health declining (3 creatures under treatment)
**When:** Conservation manager runs quota adjustment workflow
**Then:** System recommends quota reduction: 10 → 6 talons per month
**And:** SustainabilityQuotaEnforcer updates HarvestingQuota with adjusted limit and reason: "Population health concerns"
**And:** System notifies auction planning team of reduced component availability

### Scenario 3: Auction Lot Provenance Documentation
**Given:** AuctionLot "Lot #123" contains 5 Phoenix feathers
**And:** HarvestingLog shows: Feather 1 from Creature "Emberwing" (harvested 2025-02-01), Feather 2-5 from Creature "Flamecrest" (harvested 2025-02-03)
**And:** CreatureProfile for Emberwing shows: Species = Phoenix, Origin = "Volcanic Isles", Conservation Status = Monitored
**When:** ProvenanceChainBuilder assembles provenance for Lot #123
**Then:** ComponentProvenance record created with full chain of custody:
- Source creatures: Emberwing (60%), Flamecrest (40%)
- Collection dates: 2025-02-01, 2025-02-03
- Collection method: Natural molting (sustainable)
- Sustainability certification: Approved (within quota, ethical harvesting)
- Origin regions: Volcanic Isles
- Conservation status: Monitored (not endangered)

### Scenario 4: Auction Settlement with Provenance Transfer
**Given:** AuctionLot "Lot #123" won by bidder "Arcane Emporium" for 500 gold
**And:** ComponentProvenance documented and certified
**When:** AuctionSettlementProcessor runs settlement
**Then:** System creates SalesHeader (BC 36) with:
- Customer = Arcane Emporium
- Amount = 500 gold
- Auction reference = Lot #123
- Provenance documentation attached
**And:** System transfers component ownership: Weltina → Arcane Emporium
**And:** System updates ProvenanceStatus = Transferred with buyer, date, price
**And:** Payment processing follows BC native payment workflows

### Scenario 5: Patron Impact Reporting Across Conservation Programs
**Given:** Patron "Lady Silverwind" (Patronage Level = Gold) funded 10,000 gold over past year
**And:** ConservationSponsorship: Lady Silverwind sponsors "Phoenix Recovery Program"
**And:** PatronImpactCalculator aggregates outcomes:
- Phoenix population increased from 8 → 12 creatures (from Creature Care PTE)
- 3 successful breeding events (from Creature Care BreedingRecord)
- Educational programs reached 500 students (from Multi-Habitat PTE)
- Habitat improvements: new volcanic enclosure built (from Multi-Habitat HabitatProfile)
**When:** System generates ImpactReport for Lady Silverwind
**Then:** Report shows:
- Funding impact: "Your 10,000 gold contribution enabled Phoenix population growth (+50%), successful breeding programs, and educational outreach to 500 students."
- Conservation outcomes: Phoenix conservation status improved from Vulnerable → Monitored
- Recognition: Named program "Lady Silverwind Phoenix Recovery Initiative"

### Scenario 6: Ethical Restriction Overlay from Trade Compliance Engine
**Given:** Nimbus Core Trade Compliance has Weltina ethical restriction: Item Category "Endangered Creature Parts" = Prohibited (beyond legal requirements)
**And:** Species "Silver Unicorn" has conservation priority = Endangered
**And:** AuctionLot contains "Silver Unicorn horn fragment"
**When:** User attempts to create auction lot
**Then:** System blocks lot creation with error "Weltina's ethical standards prohibit trade in Endangered Creature Parts (Silver Unicorn: Endangered status)"
**And:** SustainabilityQuotaEnforcer sets harvesting quota for Silver Unicorn = 0 (automatic prohibition)

### Scenario 7: Bidder Qualification and Charlatan Blocking
**Given:** Contact "Shady Trader" attempts bidder registration for auction
**And:** Contact record shows: Qualification Status = Blocked (history of illegal component trade)
**When:** AuctionExecutionConsole loads for upcoming auction
**Then:** Shady Trader not shown in bidder list (blocked from participation)
**And:** If Shady Trader attempts to place bid, system displays error "Bidder registration required. Contact conservation office for qualification."

**Given:** Contact "Reputable Alchemist" has Qualification Status = Approved
**Then:** Reputable Alchemist appears in bidder list and can place bids

### Scenario 8: Standing Order for Institutional Buyer
**Given:** Institutional buyer "Royal Alchemical Academy" has standing order: 10 Phoenix feathers per quarter
**And:** Current quarter quota allows fulfillment
**When:** New Phoenix feathers harvested and certified
**Then:** System auto-allocates feathers to standing order (reserves from general auction inventory)
**And:** System creates ComponentProvenance with standing order reference
**And:** Quarterly delivery scheduled via Nimbus Exhibition Event Management

### Scenario 9: Patron-Sponsored Creature Harvesting Restriction
**Given:** Patron "Lord Stormwind" sponsors specific creature "Thunderclaw" (Storm Eagle)
**And:** ConservationSponsorship includes clause: "No harvesting from sponsored creature"
**When:** User attempts to create HarvestingLog for Thunderclaw
**Then:** System blocks harvesting with error "Thunderclaw is patron-sponsored by Lord Stormwind. Harvesting prohibited per sponsorship agreement."
**And:** SustainabilityQuotaEnforcer excludes Thunderclaw from eligible creatures for quota calculation

### Scenario 10: ApplicationArea UI Filtering
**Given:** User is assigned Profile = "Weltina Conservation Manager"
**And:** User opens Customer Card (BC 18) for Patron "Lady Silverwind"
**Then:** "Patron Profile" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Conservation')
**And:** FastTab shows: Patronage tier, funding history, conservation preferences, recognition level, sponsored programs
**And:** Links to: Impact reports, auction participation, event attendance, conservation program outcomes
**And:** Renewal tracking: next renewal date, engagement score, retention risk indicator

## Integration Points

### Depends On
- Nimbus Core: Communication protocols for patron communications, cultural rules, trade compliance engine for ethical restriction enforcement
- Nimbus Exhibition: Event management for auctions and patron events, CRM
- Creature Care PTE: Creature health data for quota adjustment, harvesting history

### Cross-PTE
- Advanced Creature Care: Health data informs quotas, patron-sponsored creatures have harvesting restrictions
- Multi-Habitat Management: Research findings enrich auction descriptions, Warden data provides provenance
- Delyra's Art of Facts: Component authentication partnership
