# NimbusSupply - Route Review
**Date**: 2026-02-02
**File Count**: 9
**Status**: completed

## Summary
- Total Issues: 15
- High Severity: 2
- Medium Severity: 7
- Low Severity: 6

## Findings by Category

### naming (1 issue)
- **[Low]** Table name lacks namespace context - `RouteCalculationEngine.Codeunit.al:8`
  - Codeunit named "RouteCalculationEngine" without "Supply" prefix
  - Could conflict with other route calculation engines in different domains
  - Recommendation: Consider "SupplyRouteCalculationEngine" or rely on namespace

### dataModel (4 issues)
- **[Medium]** Multiplier inconsistency across codebase - `RouteCalculationEngine.Codeunit.al:54-68`
  - GetCostMultiplier returns Green=1.0, Yellow=1.3, Orange=1.6, Red=2.0
  - RouteDifficulty table OnValidate sets Green=1.0, Yellow=1.3, Orange=1.6, Red=2.0 (same)
  - BUT ShippingCostCalculator in Logistics module uses Easy=1.0, Moderate=1.25, Difficult=1.5, Hazardous=2.0, Extreme=2.5
  - **Major inconsistency**: Two different difficulty level systems in same extension!
- **[High]** Difficulty Level enum mismatch - Multiple files
  - RouteDifficultyLevel enum has: Green, Yellow, Orange, Red (4 values)
  - ShippingCostCalculator references: Easy, Moderate, Difficult, Hazardous, Extreme (5 values)
  - These are DIFFERENT enums but serve similar purposes - architectural confusion
- **[Medium]** Missing default value logic - `RouteHeader.Table.al:93-98`
  - "Active" field has InitValue = true, which is good
  - But no validation preventing deactivation of routes actively used in transfers/shipments
- **[Low]** FlowField without CalcFormula optimization - `RouteHeader.Table.al:100-107`
  - "No. of Segments" uses simple count() formula
  - Could benefit from SIFT key on RouteSegment for large datasets

### businessLogic (2 issues)
- **[Medium]** No validation of route continuity - `RouteCalculationEngine.Codeunit.al:15-46`
  - CalculateRouteTotals sums segments but doesn't validate they form continuous path
  - Segment 1 (A→B) + Segment 2 (C→D) would be accepted despite gap
- **[Medium]** Silent modification without validation - `RouteCalculationEngine.Codeunit.al:46`
  - RouteHeader.Modify() without parameter - doesn't run triggers
  - Should use Modify(true) to ensure validation

### performance (3 issues)
- **[Medium]** Missing SetLoadFields in calculation - `RouteCalculationEngine.Codeunit.al:31`
  - RouteSegment.FindSet() loads all fields but only uses Distance, Transit Time, Difficulty Level
  - Should use: `RouteSegment.SetLoadFields("Distance (km)", "Transit Time (Hours)", "Difficulty Level");`
- **[Low]** Missing SIFT key for FlowField - `RouteHeader.Table.al:105`
  - FlowField counts RouteSegment records without corresponding SIFT key in RouteSegment table
  - Performance impact for routes with many segments
- **[Low]** Inefficient Get in calculator - `RouteCalculationEngine.Codeunit.al:24,81`
  - RouteHeader.Get() calls could use SetLoadFields to load only needed fields

### security (0 issues)
- No issues found
- All fields properly classified with DataClassification = CustomerContent

### errorHandling (1 issue)
- **[Medium]** No error handling in validation triggers - `RouteDifficulty.Table.al:78-82,92-96,106-110`
  - OnValidate triggers call Error() directly without ErrorInfo
  - Should use ErrorInfo pattern for better UX with suggested actions

### extensibility (2 issues)
- **[Medium]** Missing events for calculation - `RouteCalculationEngine.Codeunit.al`
  - CalculateRouteTotals and CalculateRouteCost lack OnBefore/OnAfter events
  - ISVs may want to customize calculation logic (e.g., seasonal adjustments)
- **[Low]** No events for difficulty validation - `RouteDifficulty.Table.al:35-68`
  - OnValidate trigger sets default multipliers but no events for override logic
  - Extensions may need different multiplier schemes

### ux (1 issue)
- **[Low]** Missing promoted actions on list page - `RouteList.Page.al`
  - No actions defined for common operations (e.g., Calculate Totals, Activate/Deactivate)
  - Users must drill down to card page for all operations

### Sustainability (1 issue)
- **[Medium]** Inconsistent documentation - `RouteCalculationEngine.Codeunit.al:53`
  - Comment says "Green=1.0, Yellow=1.3, Orange=1.6, Red=2.0"
  - But doesn't mention this conflicts with ShippingCostCalculator multipliers
  - Should document why two different systems exist or consolidate them

## Files Reviewed
- [RouteCalculationEngine.Codeunit.al](../../NimbusSupply/src/Route/RouteCalculationEngine.Codeunit.al)
- [RouteCard.Page.al](../../NimbusSupply/src/Route/RouteCard.Page.al)
- [RouteDifficulty.Page.al](../../NimbusSupply/src/Route/RouteDifficulty.Page.al)
- [RouteDifficulty.Table.al](../../NimbusSupply/src/Route/RouteDifficulty.Table.al)
- [RouteDifficultyCard.Page.al](../../NimbusSupply/src/Route/RouteDifficultyCard.Page.al)
- [RouteHeader.Table.al](../../NimbusSupply/src/Route/RouteHeader.Table.al)
- [RouteList.Page.al](../../NimbusSupply/src/Route/RouteList.Page.al)
- [RouteSegment.Table.al](../../NimbusSupply/src/Route/RouteSegment.Table.al)
- [RouteSegmentList.Page.al](../../NimbusSupply/src/Route/RouteSegmentList.Page.al)

## Notes
Route module provides the foundation for supply chain routing and cost calculation. **CRITICAL ARCHITECTURAL ISSUE**:

**Dual Difficulty Systems**: The extension has two incompatible difficulty level systems:
1. **RouteDifficultyLevel enum** (Green/Yellow/Orange/Red) used by Route module
2. **Different system referenced in Logistics** (Easy/Moderate/Difficult/Hazardous/Extreme)

The ShippingCostCalculator.GetDifficultyMultiplier() references an enum with values that don't exist in RouteDifficultyLevel. This suggests either:
- Code was copied from different module and not updated
- An enum definition is missing
- Architectural design is incomplete

This needs immediate resolution as it will cause runtime errors when ShippingCostCalculator tries to use non-existent enum values.

**Additional Concerns**:
- No validation of route segment continuity (segments must form connected path)
- RouteDifficulty table validation is robust but lacks extensibility events
- FlowField optimization missing for segment counting
