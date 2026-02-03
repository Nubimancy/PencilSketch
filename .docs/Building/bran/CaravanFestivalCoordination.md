# Bran's Caravan Festival Coordination - Extension Feature Spec

- **Object Range:** 52,000-52,799
- **Dependencies:** Nimbus Core Foundation, Nimbus Supply, Mystical Route Planning PTE
- **Purpose:** Per-city market analysis, cultural commerce rule enforcement, dynamic route profitability, and trade opportunity identification

## Features

### Per-City Market Analysis
- City-specific demand tracking by item/service category
- Competitive pricing analysis per city
- Seasonal demand patterns and trend identification
- Market saturation indicators
- Demand forecasting based on historical data

### Cultural Commerce Rule Enforcement
- Automated rule checking during order entry
- Cultural compliance reporting
- Prohibited route and goods identification
- Custom clearance requirement alerts per route segment
- Compliance audit trail

### Dynamic Route Profitability
- Real-time profitability calculation per route
- Cost vs. revenue analysis with all cost components (captain pay, preservation, portal fees, hazard)
- Route recommendation engine ranking options by profitability
- Historical profitability tracking and trending
- Break-even analysis for new routes

### Trade Opportunity Identification
- Cross-realm arbitrage opportunity detection (price differentials between cities)
- Unmet demand identification from market analysis
- Partnership opportunity recommendations
- Seasonal opportunity alerts
- Opportunity pipeline management

## Objects

### Tables
- CityMarketAnalysis - Demand and pricing data per city per item/service
- CulturalComplianceRule - Cached cultural rules for validation
- ComplianceCheckLog - Audit trail of compliance checks
- RouteProfitability - Calculated profitability per route per period
- RouteCostComponent - Cost breakdown per route (captain, preservation, portal, hazard, etc.)
- TradeOpportunity - Identified trade opportunities with status
- CompetitiveIntelligence - Market competitor data per city
- SeasonalDemandPattern - Historical seasonal patterns per city

### Table Extensions
- SalesHeaderExt - Add profitability analysis fields, cultural compliance status
- TransferHeaderExt - Add route profitability reference
- CityExt (Nimbus Core) - Add market metadata, competitive landscape

### Pages
- MarketAnalysisDashboard (Page) - Per-city demand and pricing overview
- RouteProfitabilityWorkspace (Page) - Route profitability comparison and recommendations
- TradeOpportunityList (List) - Browse and manage trade opportunities
- CulturalComplianceMonitor (Page) - Compliance status and audit trail
- SeasonalDemandAnalysis (Page) - Historical seasonal patterns
- CompetitiveIntelligenceList (List) - Market competitor data

### Codeunits
- MarketAnalysisEngine - Analyze sales data for demand patterns and pricing
- CulturalRuleValidator - Check orders/routes against cultural compliance rules
- ProfitabilityCalculator - Calculate route profitability with all cost components
- OpportunityDetectionEngine - Identify trade opportunities from market data
- SeasonalPatternAnalyzer - Detect and forecast seasonal demand patterns

## Implementation Sequence

This PTE extends Nimbus Core, Nimbus Supply, and Mystical Route Planning. Build after those foundations are complete.

### Build Order
1. **Phase 1 - Market Analysis Foundation**
   - Enum definitions (MarketDemandLevel, OpportunityStatus, ComplianceStatus)
   - CityMarketAnalysis, SeasonalDemandPattern tables
   - CityExt (Nimbus Core) for market metadata, competitive landscape
   - MarketAnalysisEngine codeunit
   - MarketAnalysisDashboard, SeasonalDemandAnalysis pages

2. **Phase 2 - Cultural Compliance System**
   - CulturalComplianceRule table (cached rules from Core)
   - ComplianceCheckLog table
   - SalesHeaderExt for cultural compliance status
   - CulturalRuleValidator codeunit
   - CulturalComplianceMonitor page

3. **Phase 3 - Route Profitability Analysis**
   - RouteProfitability, RouteCostComponent tables
   - TransferHeaderExt for route profitability reference
   - ProfitabilityCalculator codeunit
   - Integration with Mystical Route Planning for difficulty/cost data
   - RouteProfitabilityWorkspace page

4. **Phase 4 - Trade Opportunity Detection**
   - TradeOpportunity, CompetitiveIntelligence tables
   - OpportunityDetectionEngine codeunit
   - SeasonalPatternAnalyzer codeunit
   - TradeOpportunityList, CompetitiveIntelligenceList pages

5. **Phase 5 - Multi-Hero Integration Points**
   - ApplicationArea = 'Nubimancy-Logistics' for Bran-specific features
   - Profile configuration for Market Analyst and Logistics Coordinator roles
   - FastTab organization on Sales Order, City Card
   - Profitability visualization and opportunity pipeline UI

### Dependencies Before Starting
- Nimbus Core Phase 1-2 complete (City Registry, Cultural Commerce Rules)
- Nimbus Supply Phase 2 complete (Route Planning System)
- Mystical Route Planning Phase 1-3 complete (Route difficulty, portal costs)

### Enables These Features
- Advanced route planning optimization with profitability prioritization
- Cultural compliance reporting for regulatory audits
- Trade opportunity pipeline management

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 52,000-52,799
- [ ] CityMarketAnalysis has proper relationship to Nimbus Core City table
- [ ] RouteProfitability references Nimbus Supply RouteHeader
- [ ] RouteCostComponent breaks down costs: captain pay, preservation, portal fees, hazard premium
- [ ] TradeOpportunity includes status tracking (Identified, Evaluating, InProgress, Completed, Abandoned)
- [ ] Table relations defined: CityMarketAnalysis → City, RouteProfitability → RouteHeader

### Business Logic Quality
- [ ] MarketAnalysisEngine analyzes sales history for demand patterns (trending over 3+ months)
- [ ] ProfitabilityCalculator includes all cost components: route difficulty multiplier, portal fees, preservation costs
- [ ] OpportunityDetectionEngine identifies price differentials >20% between cities (arbitrage threshold)
- [ ] CulturalRuleValidator checks orders against cached rules from Core Foundation
- [ ] SeasonalPatternAnalyzer detects recurring seasonal demand (year-over-year comparison)
- [ ] Profitability trending tracks route performance over time (rolling 90-day window)

### Integration Quality
- [ ] Uses Nimbus Core City Registry for market analysis context
- [ ] Uses Nimbus Core Cultural Commerce Rules for compliance validation
- [ ] Uses Nimbus Supply Route data for profitability baseline
- [ ] Uses Mystical Route Planning difficulty scores for cost multipliers
- [ ] Feeds profitability data back into route planning for route selection
- [ ] Cultural compliance status integrated with sales order workflows

### UI Quality
- [ ] ApplicationArea = 'Nubimancy-Logistics' for all Bran festival coordination features
- [ ] MarketAnalysisDashboard shows demand heatmap by city and item category
- [ ] RouteProfitabilityWorkspace compares routes side-by-side with cost breakdown
- [ ] TradeOpportunityList shows opportunity pipeline with status indicators
- [ ] CulturalComplianceMonitor provides audit trail with drill-down to specific violations
- [ ] Sales Order has "Cultural Compliance" FastTab with rule validation status

### Code Quality
- [ ] Profitability calculation formula documented: Revenue - (Base Cost × Difficulty Multiplier + Portal Fees + Preservation + Hazard Premium)
- [ ] Demand level thresholds defined as constants (High >= 80%, Medium >= 50%, Low >= 20%, VeryLow < 20%)
- [ ] Opportunity detection algorithm documented with arbitrage threshold rationale
- [ ] Seasonal pattern detection uses statistical significance (not just simple averages)
- [ ] Error messages reference specific compliance issues ("Item X prohibited in Kingdom Y per cultural rule #123")

### Testing Readiness
- [ ] Test scenarios for route profitability with all cost components
- [ ] Test scenarios for cultural compliance validation (prohibited vs. permit-required)
- [ ] Test scenarios for trade opportunity detection (price differentials)
- [ ] Sample data: 15+ cities with market data, 10+ routes with profitability history, 5+ trade opportunities

## Integration Dependency Visualization

```
Bran's Caravan Festival Coordination (52,000-52,799)
│
├── Depends On: Nimbus Core Foundation
│   ├── City Registry → Used for: Market analysis context, competitive landscape
│   ├── Cultural Commerce Rules → Used for: Compliance validation, customs requirements
│   └── Guild System → Used for: Market intelligence gathering (guild member reports)
│
├── Depends On: Nimbus Supply (81,000-81,799)
│   ├── RouteHeader → Used for: Profitability baseline, route cost data
│   ├── Sales History → Used for: Demand pattern analysis, pricing trends
│   └── Item Management → Used for: Item category demand tracking
│
├── Depends On: Mystical Route Planning (50,000-50,799)
│   ├── Route Difficulty Scores → Used for: Cost multiplier calculations
│   ├── Portal Costs → Used for: Portal vs. traditional route profitability comparison
│   └── Geographic Challenges → Used for: Hazard premium adjustments
│
├── Extends BC Native Tables
│   ├── City (Nimbus Core 80001) → Add: Market metadata, competitive landscape indicators
│   ├── SalesHeader (BC 36) → Add: Profitability analysis fields, cultural compliance status
│   └── TransferHeader (BC 5740) → Add: Route profitability reference
│
├── Consumed By: Route Planning Optimization
│   └── Profitability data prioritizes profitable routes over shorter/faster routes
│
└── Consumed By: Cultural Compliance Reporting
    └── Audit trail feeds regulatory compliance reports and trade statistics
```

## Test Scenarios

### Scenario 1: Route Profitability with All Cost Components
**Given:** Route "Stormhaven to Frosthaven" via land route
**And:** Base shipping cost = 500 gold
**And:** Route difficulty = Red (multiplier = 2.0x from Mystical Route Planning)
**And:** Captain hazard premium for Red routes = 200 gold
**And:** Preservation cost for 5-day journey = 100 gold
**And:** Revenue from sales order = 2000 gold
**When:** ProfitabilityCalculator calculates route profitability
**Then:** Total cost = 500 × 2.0 + 200 + 100 = 1300 gold
**And:** Profit = 2000 - 1300 = 700 gold
**And:** Profitability percentage = 35% (700 / 2000)
**And:** RouteProfitability record created with cost breakdown

**Given:** Same route via portal (from Mystical Route Planning)
**And:** Portal cost = 800 gold (fixed, no difficulty multiplier)
**And:** No hazard premium (portal travel = instant, no crew risk)
**And:** No preservation cost (instant delivery)
**Then:** Total cost = 800 gold
**And:** Profit = 2000 - 800 = 1200 gold
**And:** Profitability percentage = 60%
**And:** System recommends portal route (71% more profitable)

### Scenario 2: Cultural Compliance Validation on Sales Order
**Given:** Customer "Elven Trading Co." located in Kingdom "Elven Realm"
**And:** CulturalComplianceRule cached from Core: "Necromantic Items = Prohibited in Elven Realm"
**And:** User creates Sales Order for Item "Bone Staff" (Category = Necromantic Items)
**When:** CulturalRuleValidator checks order
**Then:** System blocks order creation with error "Necromantic Items prohibited in Elven Realm (cultural rule #45)"
**And:** ComplianceCheckLog entry created: Status = Blocked, Reason = Prohibited Item
**And:** SalesHeaderExt compliance status = Failed

**Given:** Same customer, Item "Healing Potion" (Category = Medical Supplies, no restrictions)
**Then:** CulturalRuleValidator approves order
**And:** ComplianceCheckLog: Status = Approved, Reason = No Restrictions
**And:** SalesHeaderExt compliance status = Compliant

### Scenario 3: Trade Opportunity Detection via Price Differential
**Given:** CityMarketAnalysis for City "Stormhaven": Item "Healing Potions" average price = 50 gold
**And:** CityMarketAnalysis for City "Frosthaven": Item "Healing Potions" average price = 80 gold
**And:** Price differential = 60% (30 gold difference / 50 gold base)
**And:** Route "Stormhaven to Frosthaven" profitability = 35% (from Scenario 1)
**When:** OpportunityDetectionEngine runs analysis
**Then:** TradeOpportunity created: Type = PriceArbitrage, Status = Identified
**And:** Opportunity details: Buy at 50 gold in Stormhaven, sell at 80 gold in Frosthaven
**And:** Net margin after route costs: (80 - 50) - route cost per unit = profitable
**And:** Recommended action: "Increase Healing Potion shipments on Stormhaven-Frosthaven route"

**Given:** Same analysis, price differential = 10% (below 20% threshold)
**Then:** No TradeOpportunity created (below arbitrage threshold)

### Scenario 4: Seasonal Demand Pattern Detection
**Given:** CityMarketAnalysis for City "Mountain City", Item "Winter Gear"
**And:** Historical sales: Jan-Mar 2024 = 500 units, Apr-Jun 2024 = 50 units, Jul-Sep 2024 = 40 units, Oct-Dec 2024 = 480 units
**And:** Current month = November 2025
**When:** SeasonalPatternAnalyzer runs
**Then:** SeasonalDemandPattern detected: Winter Gear high demand in Q4-Q1, low demand Q2-Q3
**And:** System creates alert: "Winter Gear seasonal demand peak approaching (Q4). Increase inventory at Mountain City."
**And:** MarketAnalysisDashboard shows seasonal forecast: Expected demand Q4 2025 = 490 units (based on trend)

### Scenario 5: Unmet Demand Identification
**Given:** CityMarketAnalysis for City "Desert City", Item Category "Ice Spells"
**And:** Demand level = High (customer inquiries, unfulfilled orders)
**And:** Current supply = Low (no local suppliers)
**And:** Competitive intelligence: No competitors offering Ice Spells in Desert City
**When:** OpportunityDetectionEngine analyzes market gaps
**Then:** TradeOpportunity created: Type = UnmetDemand, Status = Identified
**And:** Opportunity details: "High demand for Ice Spells in Desert City, no local suppliers"
**And:** Recommended action: "Establish supply route for Ice Spells to Desert City (potential market leader position)"
**And:** Estimated revenue potential calculated from demand level + average city purchasing power

### Scenario 6: Route Profitability Trending Over Time
**Given:** Route "Capital to Port City" profitability history:
  - Month 1: 40% profit margin
  - Month 2: 38% profit margin
  - Month 3: 35% profit margin (declining trend)
**When:** ProfitabilityCalculator analyzes 90-day rolling window
**Then:** System flags route with alert: "Route profitability declining (40% → 35% over 3 months)"
**And:** RouteProfitabilityWorkspace shows trend graph with decline visualization
**And:** Suggested actions: "Review cost components (increased difficulty? Higher preservation costs?) or adjust pricing"

### Scenario 7: Customs Clearance Requirement Alert
**Given:** Route segment crosses Kingdom "Dwarven Realm" border
**And:** CulturalComplianceRule: "All imports require customs seal (1-day delay + 50 gold fee)"
**And:** User creates Transfer Order on this route
**When:** CulturalRuleValidator checks route segments
**Then:** System displays alert: "Customs clearance required at Dwarven Realm border (1-day delay, 50 gold fee)"
**And:** Estimated arrival time increased by 1 day
**And:** Route cost increased by 50 gold (customs fee added to RouteCostComponent)
**And:** Profitability recalculated with customs fee included

### Scenario 8: Competitive Intelligence and Market Saturation
**Given:** CompetitiveIntelligence for City "Trade Hub", Item Category "Weapons"
**And:** Competitor count = 5 established vendors
**And:** Market share analysis: Top competitor = 40%, Bran's Caravans = 10%
**And:** Market saturation indicator = High (5+ competitors in medium-sized city)
**When:** MarketAnalysisEngine evaluates market entry opportunity
**Then:** System flags: "Weapons market in Trade Hub highly saturated (5 competitors, low market share potential)"
**And:** Recommended action: "Focus on differentiation (better quality, faster delivery) or target underserved categories"

**Given:** Same city, Item Category "Rare Scrolls"
**And:** Competitor count = 0, Demand level = Medium
**Then:** TradeOpportunity created: Type = MarketEntry, Status = Identified
**And:** Opportunity: "Rare Scrolls underserved in Trade Hub (no competitors, medium demand)"

### Scenario 9: ApplicationArea UI Filtering
**Given:** User is assigned Profile = "Bran Market Analyst"
**And:** User opens Sales Order page
**Then:** "Market Analysis" FastTab is visible (ApplicationArea = 'Nubimancy-Logistics')
**And:** FastTab shows: Route profitability, cultural compliance status, trade opportunity linkage
**And:** City demand level indicator for destination city
**And:** Price comparison vs. city average pricing

**Given:** User opens City Card for "Stormhaven"
**Then:** "Market Intelligence" FastTab is visible (ApplicationArea = 'Nubimancy-Logistics')
**And:** FastTab shows: Demand heatmap by category, competitive landscape, seasonal patterns
**And:** Trade relationship status with other cities

## Integration Points

### Depends On
- Nimbus Core: City data, cultural commerce rules
- Nimbus Supply: Sales history, route data, cost data
- Mystical Route Planning: Route segments and difficulty for profitability context

### Cross-PTE
- Arcane Scroll Processing: Inventory levels inform opportunity detection, market analysis drives preservation investment
- Mystical Route Planning: Profitability drives route planning decisions, cultural compliance validates route selection
