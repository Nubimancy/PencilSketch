# Phase 7c: SetLoadFields NEEDS REVIEW Cases

**Total Cases:** 19 operations requiring deeper field usage analysis
**Review Date:** 2026-02-08
**Status:** Awaiting human decision

---

## Review Criteria

Each case below requires a decision:

**✅ APPROVE** - Add SetLoadFields with specified fields (safe optimization)
**❌ REJECT** - Do not add SetLoadFields (unsafe or unclear field usage)
**🔍 INVESTIGATE** - Need to trace external procedure code to determine field usage

---

## Nimbus Extensions (8 cases)

### 1. NimbusExhibition - ProjectManagement.al:66

**Location:** `C:\Work\nubi-ado\private\NubimancyPencilSketch\NimbusExhibition\src\Project\Cod82030.ProjectManagement.al`

**Code Context:**
```al
procedure CountOverdueMilestones(): Integer
var
    ProjectMilestone: Record "Project Milestone";
    OverdueMilestones: Integer;
begin
    OverdueMilestones := 0;
    ProjectMilestone.SetRange("Due Date", 0D, Today());
    ProjectMilestone.SetFilter(Status, '<>%1', ProjectMilestone.Status::Completed);
    if ProjectMilestone.FindSet() then
        repeat
            OverdueMilestones += 1;
        until ProjectMilestone.Next() = 0;
    exit(OverdueMilestones);
end;
```

**Issue:** Loop only counts records but uses FindSet instead of Count(). No fields are accessed in the loop body.

**Recommendation:**
- **Option A:** Replace with `exit(ProjectMilestone.Count());` (better solution)
- **Option B:** Add `ProjectMilestone.SetLoadFields();` (empty field list, loads only keys)
- **Option C:** Leave as-is (inefficient pattern but harmless)

**Decision:** [ ] Approve Option A (refactor to Count) / [ ] Approve Option B (empty SetLoadFields) / [ ] Reject

---

### 2. NimbusManufacturing - ProductionOrderManager.Codeunit.al:23

**Location:** `C:\Work\nubi-ado\private\NubimancyPencilSketch\NimbusManufacturing\src\Production\ProductionOrderManager.Codeunit.al`

**Code Context:**
```al
procedure CheckComponentAvailability(ProductionOrderNo: Code[20]): Boolean
var
    ProdOrderLine: Record "Prod. Order Line";
    ProdOrderComponent: Record "Prod. Order Component";
    Item: Record Item;
begin
    ProdOrderLine.SetRange("Prod. Order No.", ProductionOrderNo);
    if ProdOrderLine.FindSet() then
        repeat
            ProdOrderComponent.SetRange(Status, ProdOrderLine.Status);
            ProdOrderComponent.SetRange("Prod. Order No.", ProdOrderLine."Prod. Order No.");
            ProdOrderComponent.SetRange("Prod. Order Line No.", ProdOrderLine."Line No.");
            if ProdOrderComponent.FindSet() then
                repeat
                    if Item.Get(ProdOrderComponent."Item No.") then begin
                        Item.CalcFields(Inventory);
                        // availability check logic...
```

**Issue:** Nested FindSet loops. ProdOrderLine fields used: Status, "Prod. Order No.", "Line No."

**Proposed SetLoadFields:** `ProdOrderLine.SetLoadFields(Status, "Prod. Order No.", "Line No.");`

**Question:** Are any other ProdOrderLine fields accessed later in the procedure?

**Decision:** [ ] Approve / [ ] Reject / [ ] Investigate full procedure

---

### 3. NimbusManufacturing - ProductionOrderManager.Codeunit.al:28

**Location:** Same file, inner loop

**Code Context:**
```al
if ProdOrderComponent.FindSet() then
    repeat
        if Item.Get(ProdOrderComponent."Item No.") then begin
            Item.CalcFields(Inventory);
            AvailableQuantity := Item.Inventory;
            if AvailableQuantity < ProdOrderComponent."Expected Quantity" then
                exit(false);
        end;
    until ProdOrderComponent.Next() = 0;
```

**Issue:** Inner loop reads "Item No." and "Expected Quantity" from ProdOrderComponent.

**Proposed SetLoadFields:** `ProdOrderComponent.SetLoadFields("Item No.", "Expected Quantity");`

**Decision:** [ ] Approve / [ ] Reject

---

### 4-6. NimbusManufacturing - RetailInventoryManager.Codeunit.al (3 nested loops)

**Location:** `C:\Work\nubi-ado\private\NubimancyPencilSketch\NimbusManufacturing\src\Retail\RetailInventoryManager.Codeunit.al`

**Line 28:** Item.FindSet with CalcFields in loop
```al
if Item.FindSet() then
    repeat
        Item.CalcFields(Inventory);
        StockLevel := Item.Inventory;
        BelowReorder := StockLevel < RetailProfile."Reorder Point";
        if BelowReorder then
            Message('Low stock alert: %1 at %2', Item.Description, RetailProfile."Location Code");
    until Item.Next() = 0;
```

**Issue:** Uses Item.Description in Message. CalcFields requires special handling with SetLoadFields.

**Proposed SetLoadFields:** `Item.SetLoadFields(Inventory, Description);` (but CalcFields may conflict)

**Decision:** [ ] Approve / [ ] Reject (CalcFields complexity) / [ ] Investigate

---

**Line 56 & 68:** Nested loops with complex field usage
- Outer: TargetProfile.FindSet
- Inner: Item.FindSet with location filter
- Inner-inner: SourceProfile.FindSet

**Issue:** Multiple nested loops with Item, RetailProfile records. Complex field access patterns across loops.

**Recommendation:** Skip - too complex for safe optimization without extensive testing.

**Decision:** [ ] Approve investigation / [ ] Reject (too complex)

---

### 7-8. NimbusManufacturing - ProductionOrderManager (2 additional Item.Get calls with CalcFields)

**Lines 30, 93:** `Item.Get()` followed by `Item.CalcFields(Inventory)`

**Issue:** CalcFields requires the FlowField to be loaded. SetLoadFields might interfere.

**Note:** AL documentation states SetLoadFields can be used with CalcFields if the FlowField is included in the field list.

**Proposed SetLoadFields:** `Item.SetLoadFields(Inventory);`

**Decision:** [ ] Approve (documented as safe) / [ ] Reject / [ ] Test first

---

## Weltina Extensions (1 case)

### 9. WeltinaMultiHabitatManagement - HabitatProfile.Table.al:181

**Location:** `C:\Work\nubi-ado\private\NubimancyPencilSketch\WeltinaMultiHabitatManagement\src\Habitat\HabitatProfile.Table.al`

**Code Context:**
```al
procedure UpdateCapacityUtilization()
var
    HabitatCreatureAssignment: Record "Habitat Creature Assignment";
    TotalUsed: Decimal;
begin
    TotalUsed := 0;
    HabitatCreatureAssignment.SetRange("Habitat Code", "Code");
    HabitatCreatureAssignment.SetRange(Active, true);
    if HabitatCreatureAssignment.FindSet() then
        repeat
            TotalUsed += HabitatCreatureAssignment."Space Required (Sq M)";
        until HabitatCreatureAssignment.Next() = 0;

    "Used Capacity (Sq M)" := TotalUsed;
    Modify();  // <-- Modifies parent table (HabitatProfile), NOT the looped table
end;
```

**Analysis:** SetLoadFields is on HabitatCreatureAssignment (child table). The Modify() is on Rec (HabitatProfile, parent table). These are different record variables on different tables.

**Proposed SetLoadFields:** `HabitatCreatureAssignment.SetLoadFields("Space Required (Sq M)");`

**Status:** Actually SAFE - different tables, no conflict.

**Decision:** [ ] Approve (SAFE) / [ ] Reject

---

## Rini Extensions (4 cases)

### 10. RiniFighterProgressionAnalytics - PlacementMatchingEngine.Codeunit.al:138

**Location:** `C:\Work\nubi-ado\private\NubimancyPencilSketch\RiniFighterProgressionAnalytics\src\CareerTransition\PlacementMatchingEngine.Codeunit.al`

**Code Context:**
```al
procedure FindBestPlacements(FighterResourceNo: Code[20]; var TempPlacementOpp: Record "Placement Opportunity" temporary)
var
    PlacementOpportunity: Record "Placement Opportunity";
begin
    PlacementOpportunity.SetRange(Status, PlacementOpportunity.Status::Open);
    if PlacementOpportunity.FindSet() then
        repeat
            MatchScore := CalculateMatchScore(FighterResourceNo, PlacementOpportunity);
            if MatchScore > 0 then begin
                TempPlacementOpp := PlacementOpportunity;
                TempPlacementOpp."Match Score" := MatchScore;
                TempPlacementOpp.Insert();
            end;
        until PlacementOpportunity.Next() = 0;
end;
```

**Issue:**
1. PlacementOpportunity is passed to CalculateMatchScore() - need to check which fields it reads
2. Record is copied to temp table: `TempPlacementOpp := PlacementOpportunity` - requires ALL fields

**Analysis:** Record assignment `:=` requires all fields to be loaded. Cannot use SetLoadFields.

**Decision:** [ ] Reject (record assignment requires all fields) / [ ] Investigate CalculateMatchScore

---

## Delyra Extensions (6 cases)

### 11. DelyraEnchantmentRefreshServices - EnchantmentDegradationMonitor.Page.al:122

**Location:** `C:\Work\nubi-ado\private\NubimancyPencilSketch\DelyraEnchantmentRefreshServices\src\Degradation\EnchantmentDegradationMonitor.Page.al`

**Code Context (Page Action):**
```al
action(PredictDegradation)
{
    trigger OnAction()
    var
        ServiceItem: Record "Service Item";
        DegradationPredictor: Codeunit "Degradation Predictor";
    begin
        ServiceItem.SetRange("Enchantment Type Code", Rec."Enchantment Type Code");
        if ServiceItem.FindSet() then
            repeat
                DaysUntilCritical := DegradationPredictor.PredictDaysUntilCritical(
                    ServiceItem."No.",
                    ServiceItem."Enchantment Type Code",
                    ServiceItem."Enchantment Date"
                );
                // Display prediction...
```

**Issue:** ServiceItem fields used: "No.", "Enchantment Type Code", "Enchantment Date", "Item No." (likely used in display).

**Proposed SetLoadFields:** `ServiceItem.SetLoadFields("No.", "Enchantment Type Code", "Enchantment Date", "Item No.");`

**Question:** Are any other ServiceItem fields accessed in the display logic?

**Decision:** [ ] Approve / [ ] Investigate complete action code

---

### 12-13. DelyraEnchantmentRefreshServices - ServiceContractScheduler.Codeunit.al (2 loops)

**Location:** `C:\Work\nubi-ado\private\NubimancyPencilSketch\DelyraEnchantmentRefreshServices\src\Degradation\ServiceContractScheduler.Codeunit.al`

**Line 19:**
```al
if ContractHeader.FindSet() then
    repeat
        GenerateEntriesForContract(ContractHeader);
    until ContractHeader.Next() = 0;
```

**Line 77:**
```al
if ContractHeader.FindSet() then
    repeat
        SendRenewalReminder(ContractHeader);
    until ContractHeader.Next() = 0;
```

**Issue:** ContractHeader records passed to external procedures. Need to check which fields those procedures access.

**Action Required:** Trace GenerateEntriesForContract and SendRenewalReminder to determine field usage.

**Decision:** [ ] Investigate procedures / [ ] Skip (too complex)

---

### 14. DelyraPortalShopManagement - PortalTransferProcessor.Codeunit.al:31

**Location:** `C:\Work\nubi-ado\private\NubimancyPencilSketch\DelyraPortalShopManagement\src\Transfer\PortalTransferProcessor.Codeunit.al`

**Code Context:**
```al
if not PortalGateway.FindFirst() then
    exit(false);

if not GatewayMonitor.IsGatewayOperational(PortalGateway.Code) then
    exit(false);
```

**Issue:** PortalGateway passed to IsGatewayOperational which may access additional fields beyond Code.

**Proposed SetLoadFields:** `PortalGateway.SetLoadFields(Code);` (if only Code is used in IsGatewayOperational)

**Action Required:** Check IsGatewayOperational implementation.

**Decision:** [ ] Approve (if only Code used) / [ ] Investigate IsGatewayOperational

---

### 15. DelyraPortalShopManagement - PortalTransferProcessor.Codeunit.al:43

**Same pattern as #14** - PortalGateway.FindFirst() then passed to GatewayMonitor

**Decision:** [ ] Same as #14

---

### 16. DelyraPortalShopManagement - PortalShopIntegration.Codeunit.al:58

**Location:** `C:\Work\nubi-ado\private\NubimancyPencilSketch\DelyraPortalShopManagement\src\Integration\PortalShopIntegration.Codeunit.al`

**Code Context:**
```al
LocationDemandProfile.SetRange("Location Code", LocationCode);
if LocationDemandProfile.FindSet() then
    repeat
        TotalDemand += LocationDemandProfile."Demand Trend Pct";
    until LocationDemandProfile.Next() = 0;
```

**Issue:** Aggregating "Demand Trend Pct" across multiple locations.

**Proposed SetLoadFields:** `LocationDemandProfile.SetLoadFields("Demand Trend Pct");`

**Analysis:** This looks SAFE - only one field read in loop for aggregation.

**Decision:** [ ] Approve (SAFE) / [ ] Reject

---

### 17. DelyraPortalShopManagement - PortalShopIntegration.Codeunit.al:76

**Same pattern as #14, #15** - PortalGateway.FindFirst() then passed to GatewayMonitor

**Decision:** [ ] Same as #14

---

### 18. DelyraPortalShopManagement - GatewayStatusMonitor.Codeunit.al:85

**Location:** `C:\Work\nubi-ado\private\NubimancyPencilSketch\DelyraPortalShopManagement\src\Gateway\GatewayStatusMonitor.Codeunit.al`

**Code Context:**
```al
function IsMaintenanceDue(): Boolean
var
    PortalGateway: Record "Portal Gateway";
begin
    PortalGateway.SetFilter("Next Maintenance Date", '<=%1', Today());
    exit(not PortalGateway.IsEmpty());
end;
```

**Issue:** Uses IsEmpty() which doesn't load any fields anyway. SetLoadFields would have no effect.

**Analysis:** LOW VALUE - IsEmpty() is already optimized, SetLoadFields adds no benefit.

**Decision:** [ ] Reject (no benefit) / [ ] Approve (harmless but pointless)

---

### 19. DelyraPortalShopManagement - LocationDemandAnalyzer.Codeunit.al:41

**Location:** `C:\Work\nubi-ado\private\NubimancyPencilSketch\DelyraPortalShopManagement\src\Optimization\LocationDemandAnalyzer.Codeunit.al`

**Code Context:**
```al
if LocationDemandProfile.FindSet() then
    repeat
        LocationDemandProfile."Demand Trend Pct" := CalculateTrend(...);
        LocationDemandProfile."Last Updated" := CurrentDateTime;
        LocationDemandProfile.Modify(true);
    until LocationDemandProfile.Next() = 0;
```

**Issue:** Loop modifies records. Cannot use SetLoadFields before Modify() without explicit field assignment.

**Analysis:** UNSAFE - Modify() requires all fields.

**Decision:** [ ] Reject (UNSAFE - Modify operation)

---

## Summary by Decision Type

### Recommended APPROVE (6 cases):
- #3: ProdOrderComponent inner loop - clear field list
- #7-8: Item.Get with CalcFields - documented as safe
- #9: HabitatCreatureAssignment - different table than Modify target
- #16: LocationDemandProfile aggregation - single field read

### Recommended REJECT (5 cases):
- #1: Use Count() instead (better refactor)
- #6: Nested loops too complex
- #10: Record assignment requires all fields
- #18: IsEmpty() - no benefit
- #19: Modify() operation - unsafe

### Requires INVESTIGATION (8 cases):
- #2: Check full ProductionOrderManager procedure
- #4-5: CalcFields with Message - verify Description usage
- #11: Check full page action code
- #12-13: Trace GenerateEntriesForContract and SendRenewalReminder
- #14-15, #17: Check IsGatewayOperational implementation

---

## Next Steps

**Option 1: Quick Wins** - Implement the 6 APPROVE cases immediately (15 minutes)

**Option 2: Investigation Sprint** - Spend 1-2 hours tracing the 8 INVESTIGATE cases, then implement approved ones

**Option 3: Conservative** - Implement only the 6 APPROVE cases, skip the rest (low ROI for investigation time)

**Option 4: Iterative Review** - Review each case one-by-one with you, making decisions as we go

---

**Your decision?**
