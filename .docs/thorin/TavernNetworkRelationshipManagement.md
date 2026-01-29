# Thorin's Tavern Network Relationship Management - Extension Feature Spec

- **Object Range:** 63,000-63,799
- **Dependencies:** Nimbus Core Foundation, Nimbus Supply, Dwarven Ale Quality Tracking PTE
- **Purpose:** Tavern clientele analysis, ale curation, multi-tier partnership management, Caskwarden hub performance, and Alebound Courier coordination

## Features

### Tavern Clientele Analysis & Ale Curation
- Tavern profile: location, clientele demographic, cultural context, storage capacity, tap count
- Sales history analysis: what ales sell at each tavern, seasonal patterns, trends
- Clientele-based ale recommendations matching tavern customer base
- Cultural alignment ensuring selection respects local preferences
- Menu optimization: suggest optimal ale variety and rotation per tavern

### Partnership Tier Management
- Tier definitions: Basic (standard delivery), Curated (selection service), Premium (exclusive + events)
- Tier-specific pricing, delivery priority, and service levels
- Tier advancement/demotion criteria based on volume, payment, relationship quality
- Tier-specific benefits: exclusive ale access, event invitations, promotional support
- Contract management for each tier level

### Caskwarden Hub Performance Management
- Caskwarden performance metrics: delivery quality, inventory accuracy, satisfaction, financials
- Hub-level KPI tracking: throughput, quality incidents, profitability, growth
- Cross-hub benchmarking and best practice identification
- Territory and responsibility definition
- Performance review workflow with goals

### Alebound Courier Management
- Courier territory assignment and optimization
- Delivery performance: on-time rate, quality verification compliance, customer feedback
- Compensation management: base pay, performance bonuses, hazard pay
- Training and certification tracking
- Route efficiency analysis per courier
- Cross-training with Bran's Caravan Captains for shared routes

## Objects

### Tables
- TavernAlePreference - Historical and recommended ale selections per tavern
- PartnershipTier - Tier definitions with benefits, pricing, criteria
- CaskwardenPerformanceRecord - Periodic performance measurements
- CourierPerformanceRecord - Delivery performance tracking
- AleCurationRecommendation - System-generated suggestions per tavern
- TavernFeedback - Feedback from taverns on quality, delivery, selection

### Table Extensions (Using BC Native Tables)
- Customer (BC 18) - Extend for tavern profiles with clientele demographics, capacity, tap count, cultural context, partnership tier
- Resource (BC 156) - Extend for Caskwarden hub managers with performance history, territory assignment, KPI tracking
- Resource (BC 156) - Extend for Alebound Couriers with territory, certifications, performance metrics, compensation tracking
- GuildMember (Nimbus Core) - Alternative: Use core guild system for Caskwardens and Couriers as guild members

### Enums
- PartnershipLevel - Basic, Curated, Premium
- CaskwardenRating - Exceptional, Strong, Satisfactory, NeedsImprovement
- CourierCertification - Standard, HazardousRoute, PortalDelivery, PremiumService

### Table Extensions
- CustomerExt (Nimbus Supply) - Add tavern profile reference, partnership tier
- SalesHeaderExt - Add tavern delivery context, courier assignment
- LocationExt (Nimbus Supply) - Add hub Caskwarden assignment, hub performance data

### Pages
- TavernNetworkDashboard (Page) - All taverns with tier, satisfaction, delivery status
- TavernProfileCard (Card) - Detailed tavern view with clientele analysis and curation
- TavernList (List) - Browse tavern network
- PartnershipTierSetup (List) - Define tiers, benefits, criteria
- CaskwardenPerformanceDashboard (Page) - Hub-level performance across Caskwardens
- CaskwardenProfileCard (Card) - Individual Caskwarden detail
- AleboundCourierManagement (Page) - Territory, performance, compensation
- CourierList (List) - Browse couriers
- AleCurationWorkspace (Page) - Review and adjust ale recommendations per tavern

### Codeunits
- ClienteleAnalysisEngine - Analyze sales data and cultural context for recommendations
- TierEvaluationEngine - Assess tavern eligibility for tier changes
- CaskwardenPerformanceCalculator - Aggregate hub metrics for scoring
- CourierRouteOptimizer - Suggest territory adjustments for efficiency

## Implementation Sequence

This PTE extends Nimbus Core, Nimbus Supply, and the Dwarven Ale Quality Tracking PTE. Build after those foundations are complete.

### Build Order
1. **Phase 1 - Tavern Profile Foundation**
   - Enum definitions (PartnershipLevel, CaskwardenRating, CourierCertification)
   - Customer (BC 18) extension for tavern profiles (clientele demographics, capacity, tap count, cultural context)
   - TavernAlePreference, TavernFeedback tables
   - TavernNetworkDashboard, TavernProfileCard, TavernList pages

2. **Phase 2 - Partnership Tier Management**
   - PartnershipTier table with benefits, pricing, criteria
   - TierEvaluationEngine codeunit
   - PartnershipTierSetup page
   - Integration with Customer extension for tier assignment

3. **Phase 3 - Ale Curation & Clientele Analysis**
   - AleCurationRecommendation table
   - ClienteleAnalysisEngine codeunit (uses sales data from BC, quality data from Ale Quality PTE)
   - Integration with Ale Quality Tracking PTE for ale type profiles and quality data
   - AleCurationWorkspace page for reviewing and adjusting recommendations

4. **Phase 4 - Caskwarden Hub Performance**
   - CaskwardenPerformanceRecord table
   - Resource (BC 156) extension for Caskwarden hub managers (or GuildMember alternative from Core)
   - Location (BC 14) extension for hub Caskwarden assignment, hub performance data
   - CaskwardenPerformanceCalculator codeunit
   - CaskwardenPerformanceDashboard, CaskwardenProfileCard pages

5. **Phase 5 - Alebound Courier Management**
   - CourierPerformanceRecord table
   - Resource (BC 156) extension for Alebound Couriers (or GuildMember alternative from Core)
   - CourierRouteOptimizer codeunit
   - AleboundCourierManagement, CourierList pages
   - CrossGuildAssignment integration with Bran's Caravan Captains

6. **Phase 6 - Cross-PTE Integration**
   - SalesHeader extension for tavern delivery context, courier assignment
   - Integration with Community Event Orchestration for event promotion through tavern network
   - Integration with Rini's Broadcasting for tournament promotion

### Dependencies Before Starting
- Nimbus Core Phase 1 complete (City Registry for tavern locations, cultural preferences)
- Nimbus Supply Phase 1 complete (Customer management, sales data, location data)
- Dwarven Ale Quality Tracking Phase 3 complete (Ale type profiles) and Phase 4 complete (Batch quality data)

### Enables These Features
- Community Event Orchestration PTE (tavern network promotes events, event supply through network)
- Rini's Broadcasting PTE (tavern network promotes tournaments)

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 63,000-63,799
- [ ] Customer (BC 18) extended for tavern profiles (clientele demographics, capacity, tap count, cultural context, partnership tier)
- [ ] Resource (BC 156) extended for Caskwarden hub managers and Alebound Couriers (or use GuildMember from Core)
- [ ] Location (BC 14) extended for hub Caskwarden assignment, hub performance data
- [ ] SalesHeader extended for tavern delivery context, courier assignment
- [ ] Table relations: TavernAlePreference → Customer + Item, PartnershipTier → Customer, CaskwardenPerformanceRecord → Resource/GuildMember

### Business Logic Quality
- [ ] ClienteleAnalysisEngine uses sales history from BC SalesLine, quality data from Ale Quality PTE
- [ ] Ale recommendations respect cultural alignment (uses City cultural context from Core)
- [ ] TierEvaluationEngine criteria: volume thresholds, payment history, relationship quality score
- [ ] Tier advancement/demotion automated with approval workflow for edge cases
- [ ] CaskwardenPerformanceCalculator aggregates: delivery quality incidents, inventory accuracy, satisfaction surveys, financials
- [ ] CourierRouteOptimizer considers territory balance, delivery density, courier skill level
- [ ] Cross-training with Bran's Caravan Captains tracked in CrossGuildAssignment (shared routes)

### Integration Quality
- [ ] Uses Nimbus Core City Registry for tavern locations and cultural preferences
- [ ] Uses Nimbus Supply Customer management, sales data, location data
- [ ] Uses Ale Quality Tracking PTE for quality data, ale type profiles, batch quality
- [ ] Feeds quality feedback from taverns back to Ale Quality PTE for brewery scoring
- [ ] Integrates with Community Event Orchestration for event promotion through tavern network
- [ ] Integrates with Rini's Broadcasting for tournament promotion
- [ ] Cross-guild coordination with Bran's Caravan Captains for shared routes

### UI Quality
- [ ] ApplicationArea = 'Nubimancy-Distribution' for Thorin-specific features
- [ ] TavernNetworkDashboard shows all taverns with tier, satisfaction, delivery status, upcoming deliveries
- [ ] TavernProfileCard has "Clientele Analysis" FastTab with demographics, cultural context, recommended ales
- [ ] AleCurationWorkspace displays system recommendations with ability to override based on Thorin expertise
- [ ] CaskwardenPerformanceDashboard shows cross-hub benchmarking with KPI visualization
- [ ] Customer Card has "Tavern Profile" FastTab (ApplicationArea = 'Nubimancy-Distribution') with capacity, tap count, partnership tier

### Code Quality
- [ ] Partnership tier criteria defined as constants (Basic: 0-50 barrels/year, Curated: 51-200, Premium: 201+)
- [ ] Caskwarden performance ratings defined with thresholds (Exceptional >= 90%, Strong >= 80%, Satisfactory >= 70%)
- [ ] Courier certification levels documented with training requirements
- [ ] Clientele analysis considers: sales velocity, seasonal patterns, ale variety preference, cultural alignment
- [ ] Error messages reference specific taverns and relationships ("Tavern 'The Frothing Mug' below minimum volume for Curated tier")

### Testing Readiness
- [ ] Test scenarios for partnership tier advancement based on volume and quality
- [ ] Test scenarios for ale curation recommendations based on clientele demographics
- [ ] Test scenarios for Caskwarden performance scoring and cross-hub benchmarking
- [ ] Sample data: 30+ taverns across partnership tiers, 5+ Caskwardens with varying performance, 10+ Alebound Couriers

## Integration Dependency Visualization

```
Thorin's Tavern Network Relationship Management (63,000-63,799)
│
├── Depends On: Nimbus Core Foundation
│   ├── City Registry → Used for: Tavern locations, cultural preferences for ale curation
│   ├── Guild Management → Optional alternative for: Caskwarden and Courier tracking (vs. Resource extensions)
│   └── Cultural Calendar → Used for: Seasonal ale recommendations aligned with local celebrations
│
├── Depends On: Nimbus Supply (81,000-81,799)
│   ├── Customer Management → Extended for: Tavern profiles with clientele demographics, partnership tier
│   ├── Sales Data → Used for: Historical ale preference analysis, volume tracking
│   ├── Location Management → Extended for: Hub Caskwarden assignment, hub performance data
│   └── Inventory Tracking → Used for: Tavern capacity planning, tap count vs. stock
│
├── Depends On: Dwarven Ale Quality Tracking PTE (62,000-62,799)
│   ├── Ale Type Profiles → Used for: Ale curation recommendations matching tavern clientele
│   ├── Batch Quality Data → Used for: Quality reporting to taverns, tavern feedback loop
│   └── Quality Incidents → Feeds into: Caskwarden performance scoring, tavern satisfaction
│
├── Extends BC Native Tables
│   ├── Customer (BC 18) → Tavern profiles: clientele demographics, capacity, tap count, cultural context, partnership tier
│   ├── Resource (BC 156) → Caskwarden hub managers: performance history, territory, KPI tracking
│   ├── Resource (BC 156) → Alebound Couriers: territory, certifications, performance metrics, compensation
│   ├── Location (BC 14) → Hub Caskwarden assignment, hub performance data
│   └── SalesHeader → Tavern delivery context, courier assignment for traceability
│
├── Consumed By: Community Event Orchestration PTE (64,000-64,799)
│   └── Tavern network promotes events, tavern data helps plan event ale selection, hubs stage events
│
├── Consumed By: Rini's Broadcasting PTE (71,000-71,799)
│   └── Tavern network promotes tournaments, taverns host viewing events
│
└── Cross-Guild Coordination: Bran's Caravan Management
    └── CrossGuildAssignment for shared routes with Caravan Captains and Alebound Couriers
```

## Test Scenarios

### Scenario 1: Partnership Tier Advancement Based on Volume
**Given:** Tavern "The Golden Tankard" has Basic tier (0-50 barrels/year)
**And:** Sales history shows: 55 barrels delivered in past 12 months
**And:** Payment history: 100% on-time payment, no disputes
**And:** Quality feedback: 4.5/5 average satisfaction rating
**When:** TierEvaluationEngine runs monthly tier review
**Then:** System recommends tier advancement to Curated (51-200 barrels/year)
**And:** Notification sent to Caskwarden for approval: "Golden Tankard eligible for Curated tier upgrade"
**And:** Upon approval, Customer record updated with new tier, new pricing applied to future orders

**Given:** Tavern "The Rusty Nail" has Curated tier
**And:** Sales history shows: 42 barrels in past 12 months (below 51 threshold)
**And:** Payment history: 2 late payments in past quarter
**Then:** System recommends tier demotion to Basic with 30-day grace period
**And:** Warning notification sent to tavern: opportunity to increase orders to maintain tier

### Scenario 2: Ale Curation Based on Clientele Demographics
**Given:** Tavern "The Scholar's Rest" profile: clientele = academics and wizards, cultural context = arcane district
**And:** Sales history: high sales of alchemical ales, low sales of traditional ales
**And:** Ale Quality PTE shows: new seasonal ale "Moonweave Stout" (Category = Alchemical)
**When:** ClienteleAnalysisEngine generates curation recommendations
**Then:** AleCurationRecommendation created: "Add Moonweave Stout to Scholar's Rest menu"
**And:** Recommendation rationale: "Aligns with clientele preference for alchemical ales, seasonal availability, high quality rating"
**And:** AleCurationWorkspace shows recommendation with one-click approval

**Given:** Tavern "The Miner's Pick" profile: clientele = laborers and miners, cultural context = industrial district
**And:** Sales history: high sales of traditional stouts and hearty ales
**Then:** System does NOT recommend Moonweave Stout (misaligned with clientele)
**And:** Instead recommends: "Ironforge Dark Stout" (traditional, hearty, affordable)

### Scenario 3: Caskwarden Hub Performance Scoring
**Given:** Caskwarden "Grimli Ironkeg" manages Hub A for 3 months
**And:** Performance metrics: delivery quality = 92% on-time, inventory accuracy = 98%, satisfaction surveys = 4.2/5 average
**And:** Financial metrics: profitability = +15% vs. budget, growth = +8% new tavern contracts
**And:** Quality incidents: 2 minor incidents resolved quickly, 0 major incidents
**When:** CaskwardenPerformanceCalculator aggregates quarterly performance
**Then:** CaskwardenPerformanceRecord created with rating = Strong (80-90% overall score)
**And:** CaskwardenPerformanceDashboard shows Grimli ranked 2nd out of 5 Caskwardens
**And:** Best practice identified: Grimli's inventory accuracy process shared across hubs

**Given:** Caskwarden "Sloppy Sam" manages Hub B
**And:** Performance metrics: delivery quality = 68% on-time (below threshold), inventory accuracy = 82%
**Then:** CaskwardenPerformanceRecord rating = NeedsImprovement (below 70% overall)
**And:** Performance review workflow triggered with improvement goals and 60-day timeline

### Scenario 4: Courier Route Optimization by Territory
**Given:** Alebound Courier "Swift Stonefoot" assigned territory = Northern District
**And:** Delivery density: 15 taverns, average route length = 25 miles
**And:** Courier performance: 95% on-time rate, 100% quality verification compliance
**When:** CourierRouteOptimizer analyzes territory balance
**Then:** System suggests: "Reassign 3 taverns from Northern to Central District to balance courier workload"
**And:** Proposed reassignment reduces Swift's route length to 18 miles, improves delivery time

**Given:** New tavern "The Distant Inn" opens in remote location (40 miles from nearest hub)
**And:** No existing courier has this area in territory
**Then:** System suggests: "Extend Swift Stonefoot's territory to include Distant Inn (hazardous route certification required)"
**And:** Training recommendation: "Swift needs HazardousRoute certification for remote deliveries"

### Scenario 5: Cross-Guild Coordination with Bran's Caravan Captains
**Given:** Alebound Courier "Thora Barrelhaul" delivers to tavern "The Border Outpost" (remote, shared route with Bran)
**And:** Bran's Caravan Captain "Roderic Swiftwheel" travels same route weekly for scroll deliveries
**And:** Both heroes have deliveries scheduled for next week
**When:** CrossGuildAssignment coordination engine identifies shared route opportunity
**Then:** System creates SharedConvoySchedule: Thora + Roderic travel together for safety and efficiency
**And:** Cost allocation: 60% Thorin (barrels are heavier), 40% Bran (scrolls are lighter)
**And:** CrossGuildAssignment record tracks: shared route, cost split, delivery success rate

**Given:** Shared convoy completes delivery successfully
**Then:** Both Thora's CourierPerformanceRecord and Roderic's Caravan performance updated with positive shared delivery
**And:** Future route planning prioritizes shared convoys for this route (safer, more efficient)

### Scenario 6: Tavern Feedback Loop to Ale Quality PTE
**Given:** Tavern "The Frothing Mug" receives Batch #5678 with quality issue (BelowStandard)
**And:** Tavern reports feedback: "Ale arrived warm, taste compromised"
**When:** TavernFeedback record created in Tavern Network PTE
**Then:** System creates QualityIncident in Ale Quality Tracking PTE with reference to TavernFeedback
**And:** Root cause investigation traces back to: inadequate preservation during warm-climate route
**And:** Brewery "Mountain Brew Co." quality score adjusted downward (if brewery responsibility)
**And:** Caskwarden performance score adjusted downward (if delivery quality issue)
**And:** Feedback visible on TavernProfileCard and BreweryQualityScorecard (cross-PTE integration)

### Scenario 7: Event Promotion Through Tavern Network
**Given:** Rini schedules Pinnacle League tournament event in City "Silverpeak"
**And:** Tavern Network has 8 taverns in Silverpeak with Premium and Curated tiers
**When:** Community Event Orchestration PTE requests event promotion through Tavern Network
**Then:** System identifies Premium tier taverns for exclusive event ale supply
**And:** Event promotion notifications sent to all 8 taverns with tournament schedule
**And:** Premium taverns offered: "Exclusive tournament ale package with event pricing"
**And:** Curated/Basic taverns offered: "Standard tournament ale supply"

### Scenario 8: ApplicationArea UI Filtering for Tavern Profile
**Given:** User is assigned Profile = "Thorin Distribution Manager"
**And:** User opens Customer Card for "The Prancing Pony" (tavern customer)
**Then:** "Tavern Profile" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Distribution')
**And:** FastTab shows: clientele demographics, capacity (3 barrels), tap count (6 taps), cultural context (travelers + locals)
**And:** Partnership tier = Curated with benefits: curated ale selection service, priority delivery
**And:** Link to TavernAlePreference for recommended ales
**And:** Recent TavernFeedback visible with satisfaction trends

**Given:** User is assigned Profile = "Basic Sales User" (standard BC profile, no Nubimancy distribution)
**Then:** "Tavern Profile" FastTab is NOT visible (ApplicationArea filtering)
**And:** Customer Card shows standard BC fields only

## Integration Points

### Depends On
- Nimbus Core: City registry for tavern locations, cultural preferences, guild management
- Nimbus Supply: Customer management, sales data, location data
- Ale Quality Tracking PTE: Quality data, ale type profiles

### Cross-PTE
- Ale Quality Tracking: Quality data informs tavern reporting, feedback drives brewery scoring
- Community Event Orchestration: Tavern network promotes events, event supply through network
- Rini's Broadcasting: Tavern network promotes tournaments
