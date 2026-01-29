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

## Integration Points

### Depends On
- Nimbus Core: City data, cultural commerce rules
- Nimbus Supply: Sales history, route data, cost data
- Mystical Route Planning: Route segments and difficulty for profitability context

### Cross-PTE
- Arcane Scroll Processing: Inventory levels inform opportunity detection, market analysis drives preservation investment
- Mystical Route Planning: Profitability drives route planning decisions, cultural compliance validates route selection
