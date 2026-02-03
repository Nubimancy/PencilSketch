# Rini's Dimensional Tournament Brackets - Extension Feature Spec

- **Object Range:** 53,000-53,799
- **Dependencies:** Nimbus Core Foundation, Nimbus Exhibition
- **Purpose:** Arena-specific tournament bracket management with environmental factors, cross-arena qualification, and dynamic match management

## Features

### Arena-Specific Tournament Bracket Generation
- Tournament template definitions per arena type (sea, underground, volcanic, desert, mountain)
- Arena-specific rule sets modifying standard bracket progression
- Environmental hazard integration into match scheduling
- Weight class and combat style categorization per arena compatibility
- Cultural rule compliance per host city (restricted techniques, required rituals, timing constraints)

### Cross-Arena Qualification System
- Point accumulation system across all 5 arenas
- Arena-specific point weighting (harder environments award more)
- Qualification thresholds for The Peak championship
- Season-based qualification periods with rollover rules
- Wildcard and special invitation management for The Peak

### Dynamic Match Management
- Real-time environmental condition monitoring integration
- Match delay/reschedule logic based on safety thresholds
- Judge scoring with environmental factor weighting
- Match result recording with full context (arena, conditions, techniques)
- Automatic bracket advancement and loser bracket routing

## Objects

### Tables
- TournamentTemplate - Arena-specific tournament structure definitions
- ArenaRuleSet - Rules and modifiers per arena type
- TournamentBracket - Generated bracket with match slots
- MatchRecord - Detailed match outcomes with environmental context
- QualificationPointLedger - Cross-arena points per fighter per season
- EnvironmentalConditionLog - Arena conditions at match time
- ArenaProfile - Arena master data (5 arenas)

### Enums
- ArenaType - Sea, Underground, Volcanic, Desert, Mountain
- MatchResult - Win, Loss, Draw, NoContest, Disqualification
- QualificationStatus - Unranked, Qualifying, Qualified, Champion
- EnvironmentalSeverity - Normal, Elevated, Hazardous, Dangerous, Extreme

### Table Extensions
- EventHeaderExt (Nimbus Exhibition) - Add arena type, environmental status, tournament template
- RegistrationEntryExt (Nimbus Exhibition) - Add qualification points, arena preferences, combat style
- CityExt (Nimbus Core) - Add arena facility reference, cultural combat rules

### Pages
- TournamentPlanningWorkspace (Page) - Design brackets with arena-specific rules
- MatchExecutionConsole (Page) - Real-time match management with environmental monitoring
- QualificationStandingsDashboard (Page) - Cross-arena fighter qualification progress
- ArenaRuleSetSetup (List) - Configure rules per arena type
- PeakInvitationManagement (Page) - Championship qualification review and invitation
- ArenaProfileCard (Card) - Arena detail with environmental data

### Codeunits
- BracketGenerationEngine - Create brackets from templates with arena rules
- QualificationCalculator - Aggregate cross-arena points with weighting
- MatchResultProcessor - Record outcomes, update brackets, trigger ranking updates
- EnvironmentalSafetyValidator - Check conditions against safety thresholds

## Implementation Sequence

This PTE extends Nimbus Core Foundation and Nimbus Exhibition. Build after those foundations are complete.

### Build Order
1. **Phase 1 - Arena Master Data**
   - Enum definitions (ArenaType, MatchResult, QualificationStatus, EnvironmentalSeverity)
   - ArenaProfile table with arena master data for 5 arenas
   - CityExt (Nimbus Core) extension with arena facility reference, cultural combat rules
   - ArenaProfileCard page

2. **Phase 2 - Tournament Structure**
   - TournamentTemplate, ArenaRuleSet tables
   - EventHeaderExt (Nimbus Exhibition) with arena type, environmental status, tournament template
   - BracketGenerationEngine codeunit
   - TournamentPlanningWorkspace, ArenaRuleSetSetup pages

3. **Phase 3 - Match Management**
   - TournamentBracket, MatchRecord, EnvironmentalConditionLog tables
   - MatchResultProcessor, EnvironmentalSafetyValidator codeunits
   - MatchExecutionConsole page
   - Integration with Nimbus Exhibition registration for participant matching

4. **Phase 4 - Qualification System**
   - QualificationPointLedger table
   - RegistrationEntryExt (Nimbus Exhibition) with qualification points, arena preferences, combat style
   - QualificationCalculator codeunit
   - QualificationStandingsDashboard, PeakInvitationManagement pages

5. **Phase 5 - Cross-PTE Integration**
   - Match data feed to Fighter Progression Analytics PTE
   - Bracket updates feed to Sports Broadcasting PTE
   - Environmental monitoring integration with Nimbus Core climate data

### Dependencies Before Starting
- Nimbus Core Phase 1-2 complete (City Registry, Cultural Commerce Rules)
- Nimbus Exhibition complete (Event management, registration, facility scheduling)

### Enables These PTEs
- Fighter Progression Analytics PTE (requires match results from Phase 3)
- Sports Broadcasting PTE (requires bracket updates and qualification data from Phase 4)

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 53,000-53,799
- [ ] ArenaProfile has proper linking to City (Nimbus Core) for arena locations
- [ ] TournamentBracket follows BC document pattern (Header/Line structure)
- [ ] MatchRecord has complete context fields (arena, conditions, techniques, judges)
- [ ] QualificationPointLedger tracks points per fighter per season with arena weighting
- [ ] EnvironmentalConditionLog captures real-time conditions at match time
- [ ] Table relations: TournamentBracket → TournamentTemplate, MatchRecord → TournamentBracket, QualificationPointLedger → Resource/Contact

### Business Logic Quality
- [ ] BracketGenerationEngine respects arena-specific rule sets (weight class restrictions, technique limitations)
- [ ] QualificationCalculator applies arena difficulty weighting correctly (volcanic = 1.5x, sea = 1.3x, desert = 1.2x, underground = 1.1x, mountain = 1.0x baseline)
- [ ] EnvironmentalSafetyValidator checks conditions against thresholds before match start
- [ ] MatchResultProcessor updates bracket, loser bracket, and qualification points atomically
- [ ] Cultural rule compliance enforced per host city (restricted techniques, required rituals)

### Integration Quality
- [ ] Uses Nimbus Core City registry for arena locations and cultural combat rules
- [ ] Extends Nimbus Exhibition EventHeader for tournament context
- [ ] Extends Nimbus Exhibition RegistrationEntry for qualification tracking
- [ ] Feeds match results to Fighter Progression Analytics PTE
- [ ] Feeds bracket updates to Sports Broadcasting PTE
- [ ] Environmental monitoring uses Nimbus Core climate zone data

### UI Quality
- [ ] ApplicationArea = 'Nubimancy-Arena' for Rini-specific features
- [ ] TournamentPlanningWorkspace shows arena rule differences clearly
- [ ] MatchExecutionConsole displays real-time environmental conditions with safety indicators
- [ ] QualificationStandingsDashboard shows cross-arena points with visual weighting indicators
- [ ] PeakInvitationManagement shows qualification thresholds and wildcard slots
- [ ] ArenaProfileCard displays environmental risk factors and capacity

### Code Quality
- [ ] Arena difficulty weighting factors documented as constants (not magic numbers)
- [ ] Environmental severity thresholds defined clearly (Normal < 20%, Elevated 20-40%, Hazardous 40-60%, Dangerous 60-80%, Extreme > 80%)
- [ ] Bracket advancement logic handles draws, no-contests, disqualifications
- [ ] Match rescheduling logic considers arena availability and fighter recovery time
- [ ] Error messages reference specific arena rules ("Grappling techniques restricted at Sea Arena per host city cultural rules")

### Testing Readiness
- [ ] Test scenarios for bracket generation with arena-specific rules
- [ ] Test scenarios for cross-arena qualification point accumulation
- [ ] Test scenarios for environmental condition match delays
- [ ] Sample data: 5 arenas, 50+ fighters, 10+ tournaments per arena per season

## Integration Dependency Visualization

```
Rini's Dimensional Tournament Brackets (53,000-53,799)
│
├── Depends On: Nimbus Core Foundation
│   ├── City Registry → Used for: Arena locations, cultural combat rules per host city
│   ├── Cultural Commerce Rules → Used for: Restricted techniques, required rituals, timing constraints
│   └── Climate Hierarchy → Used for: Environmental condition monitoring per arena location
│
├── Depends On: Nimbus Exhibition (82,000-82,799)
│   ├── Event Management → Extended for: Tournament scheduling, arena booking, participant registration
│   ├── Registration System → Extended for: Fighter enrollment, qualification tracking, combat style profiling
│   └── Facility Scheduling → Used for: Arena availability, multi-arena coordination, Peak championship scheduling
│
├── Extends BC Native Tables
│   └── (Via Nimbus Exhibition extensions to Customer/Vendor/Contact for participant tracking)
│
├── Consumed By: Fighter Progression Analytics (54,000-54,799)
│   ├── Match results feed performance metrics
│   ├── Qualification points drive career milestones
│   └── Arena-specific win/loss data informs strength/weakness profiling
│
├── Consumed By: Multi-Realm Sports Broadcasting (55,000-55,799)
│   ├── Bracket updates feed broadcast content
│   ├── Qualification announcements are major promotional events
│   └── Match schedules coordinate with promotional campaigns
│
└── Cross-Arena Dependencies
    ├── 5 Arena Profiles: Sea, Underground, Volcanic, Desert, Mountain
    ├── Arena-specific rule sets modify standard progression
    └── The Peak championship aggregates all arena qualification systems
```

## Test Scenarios

### Scenario 1: Arena-Specific Bracket Generation
**Given:** Tournament template "Underground Gauntlet" for Underground Arena
**And:** Arena rule set specifies: No aerial techniques, reduced visibility combat allowed, weight class restrictions +10% heavier
**And:** 32 fighters registered with combat styles: 20 ground-focused, 12 mixed (including aerial)
**When:** BracketGenerationEngine creates bracket
**Then:** All 32 fighters seeded based on qualification points
**And:** System flags 12 mixed-style fighters: "Aerial techniques restricted at Underground Arena per rule set"
**And:** Bracket respects cultural rules from host city (e.g., no combat on holy days)

### Scenario 2: Cross-Arena Qualification Point Accumulation
**Given:** Fighter "Ironhand" competes across all 5 arenas in Season 1
**And:** Results: Volcanic Arena (1st place, 100 base points × 1.5x = 150), Sea Arena (3rd place, 60 base × 1.3x = 78), Desert Arena (2nd place, 80 base × 1.2x = 96), Underground Arena (1st place, 100 base × 1.1x = 110), Mountain Arena (4th place, 50 base × 1.0x = 50)
**When:** QualificationCalculator aggregates points
**Then:** Total qualification points = 484 (150+78+96+110+50)
**And:** Qualification status = "Qualified for The Peak" (threshold = 400 points)
**And:** QualificationStandingsDashboard shows Ironhand in top 10 ranked fighters

**Given:** Fighter "Swiftblade" competes only at Sea and Desert arenas
**And:** Results: Sea Arena (1st, 100 × 1.3x = 130), Desert Arena (1st, 100 × 1.2x = 120)
**Then:** Total points = 250, status = "Qualifying" (below 400 threshold)

### Scenario 3: Environmental Condition Match Delay
**Given:** Match scheduled at Volcanic Arena between "Blazefist" and "Stoneshield"
**And:** Pre-match environmental check: lava flow activity = 65% (Dangerous severity)
**When:** EnvironmentalSafetyValidator runs
**Then:** System blocks match start with error "Volcanic Arena conditions exceed safety threshold (65% > 60% Dangerous limit)"
**And:** MatchExecutionConsole prompts: "Delay match or relocate to alternate arena?"
**And:** System logs EnvironmentalConditionLog entry with timestamp and severity

**Given:** Conditions improve to 55% (Hazardous but acceptable)
**And:** User clears safety hold
**Then:** Match proceeds with environmental weighting applied to scores

### Scenario 4: Match Result Processing and Bracket Advancement
**Given:** Tournament bracket "Desert Storm Championship" round 1, 16 fighters
**And:** Match 1: Fighter A defeats Fighter B (2 rounds to 1)
**When:** MatchResultProcessor records outcome
**Then:** MatchRecord created with: Arena = Desert, Conditions = Elevated (sandstorm 30%), Techniques = ground combat, Judge scores, Environmental context
**And:** Fighter A advances to round 2 winner's bracket slot
**And:** Fighter B routes to loser's bracket slot (double elimination format)
**And:** QualificationPointLedger updated: Fighter A +15 points (win × Desert weighting), Fighter B +5 points (participation)

### Scenario 5: Cultural Rule Compliance Validation
**Given:** Sea Arena in host city "Azure Cove" has cultural rule: "No strikes to fallen opponent (cultural honor code)"
**And:** Match between "Wavecrasher" and "Tidecaller"
**When:** Judge enters match result with technique: "Ground strikes after knockdown"
**Then:** System validates against cultural rules, flags violation
**And:** MatchResultProcessor prompts: "Technique 'Ground strikes' may violate Azure Cove honor code. Confirm or adjust?"
**And:** If confirmed, match record flagged for cultural review

### Scenario 6: The Peak Championship Qualification Cutoff
**Given:** Season 1 qualification period ending in 7 days
**And:** Qualification threshold = 400 points, currently 8 fighters qualified
**And:** The Peak capacity = 16 fighters (8 qualified + 8 wildcard invitations)
**And:** Fighter "Shadowstrike" has 380 points, ranked 9th
**When:** User opens PeakInvitationManagement
**Then:** System shows: 8 qualified fighters, 8 wildcard slots available
**And:** Shadowstrike shown in "Near Qualification" list (380/400 points, needs 20 more)
**And:** System calculates: "Shadowstrike needs 2nd place at Mountain Arena or 1st at any weighted arena to qualify"

**Given:** Wildcard selection process
**And:** Shadowstrike wins next tournament (390 total points, still below 400)
**Then:** Shadowstrike eligible for wildcard invitation
**And:** PeakInvitationManagement allows manual invitation with approval reason

### Scenario 7: Dynamic Match Rescheduling for Arena Availability
**Given:** Underground Arena has back-to-back tournaments scheduled
**And:** Tournament A round 2 runs long due to environmental delays
**And:** Tournament B round 1 scheduled to start in 2 hours
**When:** MatchExecutionConsole detects scheduling conflict
**Then:** System suggests: "Delay Tournament B by 3 hours or relocate round 1 to Mountain Arena (available)"
**And:** User selects relocation
**And:** BracketGenerationEngine updates Tournament B bracket: Arena = Mountain (not Underground as originally planned)
**And:** System adjusts arena-specific rules for relocated matches

### Scenario 8: ApplicationArea UI Filtering
**Given:** User is assigned Profile = "Rini Arena Tournament Coordinator"
**And:** User opens EventHeaderExt for "Volcanic Inferno Championship"
**Then:** "Tournament Management" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Arena')
**And:** FastTab shows: Arena type, environmental status, tournament template, bracket generation status
**And:** MatchExecutionConsole accessible from event card
**And:** Link to QualificationStandingsDashboard for real-time ranking view

## Integration Points

### Depends On
- Nimbus Core: City registry for arena locations, cultural combat rules
- Nimbus Exhibition: Event management, registration, facility scheduling

### Cross-PTE
- Fighter Progression Analytics: Match results feed performance data, qualification points drive career milestones
- Multi-Realm Sports Broadcasting: Bracket updates feed broadcasts, qualification announcements are major events
