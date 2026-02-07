# Nubimancy Code Improvement Instructions for Autonomous Agents

---
## CRITICAL: Context Compaction Protocol

**BEFORE proceeding after any context compaction/summarization:**
1. Re-read this entire instruction file
2. Re-read `improvement-progress.json`
3. Check `git status` / `git diff` for uncommitted work from previous sessions
4. Do NOT rely on summarized context — always refresh from source files

---

## Tool Constraints

Use ONLY these tools. Do NOT use PowerShell, Python, node, or any other scripting language.

**File operations (use dedicated tools, NOT Bash):**
- **Find files:** `Glob` (never `find`, `Get-ChildItem`, `dir /s`)
- **Search content:** `Grep` (never `grep`, `rg`, `findstr`, `Select-String`)
- **Read files:** `Read` (never `cat`, `head`, `tail`, `type`, `Get-Content`)
- **Edit files:** `Edit` (never `sed`, `awk`, PowerShell)
- **Write files:** `Write` (never `echo >`, heredoc, `Set-Content`)

**Bash — git commands only, no pipes or chaining:**
- `git status` / `git diff` / `git add` / `git commit` / `git checkout -b`
- Run each git command as a **separate Bash call** — do NOT chain with `&&`, `|`, or `;`
- Do NOT use `ls`, `cat`, `grep`, `find`, or any non-git command via Bash

**Parallel work:** `Task` tool with `subagent_type: "general-purpose"`

---

## Configuration

**Target Model:** Sonnet (`model: "sonnet"`, `subagent_type: "general-purpose"`)
**Escalate to Opus only for:** cross-file architectural reasoning, event publisher design, naming refactoring impact analysis.

**Project:** 20 Business Central AL extensions, 701 files, 108 modules
- **Reviews:** `.docs\Reviewing\ByModule\{ExtensionName}-{ModuleName}.md`
- **Progress:** `.docs\Improving\improvement-progress.json`
- **Source:** `src/{ModuleName}/*.al`

---

## Workflow: How to Process One Category

This is the core loop. Every improvement session follows this pattern:

```
0. BRANCH CHECK (once per session)
   - Run: git branch --show-current
   - If already on an improve/* branch: STAY ON IT, do not create a new one
   - If on main: git checkout -b improve/{category}-{date}
   - Example: git checkout -b improve/dataclassification-2026-02-07

1. CHECK RESUMABILITY
   - Read improvement-progress.json → which extensions/modules are already done?
   - Check git diff → any uncommitted changes from a prior session?

2. FIND WORK (use Detection Patterns below)
   - Glob for target file types
   - Grep for the violation pattern
   - Grep again to exclude files already fixed
   - Result: list of files needing this fix

3. FIX EACH FILE
   - Read the file (ALWAYS read before editing)
   - Apply the fix using Edit tool with exact string matching
   - If Edit fails (non-unique match): add more surrounding context to old_string
   - If unsure about a fix: skip it, log as "requires review" in progress.json

4. CHECKPOINT (every 10-15 files)
   - Update improvement-progress.json with completed files
   - If context is growing large: finish current file, checkpoint, stop

5. AFTER COMPLETING AN EXTENSION
   - Update improvement-progress.json: mark extension's category as completed
   - git add the modified .al files + improvement-progress.json
   - git commit with descriptive message
   - Continue to next extension
```

---

## Detection Patterns & Fix Templates

Each category below has: **how to find violations**, **how to fix them**, and **automation level**.

### 1. Security: DataClassification (CRITICAL — Mechanical)

**⚠️ INHERITANCE RULE:** In AL, fields inherit `DataClassification` from the table-level property.
If the table declares `DataClassification = CustomerContent;` (or any value), all fields inherit it.
Only add field-level DataClassification when:
- The TABLE has NO `DataClassification` property, OR
- A specific field needs a DIFFERENT classification than the table default

**Find (two-step detection):**
1. Grep `DataClassification = ` at TABLE level in `src/**/*.Table.al` — note which tables HAVE it
2. For tables WITHOUT a table-level DataClassification: Grep `field\(\d+;` and check each field
3. For tables WITH a table-level DataClassification: SKIP — fields inherit, no action needed

**Exclude:** Fields that already have their own `DataClassification` property
**Fix:** Add `DataClassification = ToBeClassified;` only to fields in tables lacking table-level classification

```al
// TABLE WITHOUT table-level DataClassification — fields need it:
table 80099 SomeTable
{
    Caption = 'Some Table';
    // No DataClassification here!

    fields
    {
        field(1; MyField; Code[20])
        {
            DataClassification = ToBeClassified;  // ← ADD THIS
        }
    }
}

// TABLE WITH table-level DataClassification — fields inherit, DO NOT ADD:
table 80000 "General Setup"
{
    DataClassification = CustomerContent;  // ← Fields inherit this

    fields
    {
        field(10; "Default Climate Zone"; Enum "Climate Zone")
        {
            // ✓ Correct — inherits CustomerContent from table
            // ✗ Do NOT add DataClassification = ToBeClassified here
        }
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = SystemMetadata;  // ✓ Override is fine
        }
    }
}
```

### 2. Performance: SetLoadFields (HIGH — Human-Reviewed, NOT Mechanical)

**DO NOT FIX autonomously.** Log violations in improvement-progress.json under `pendingDecisions`.

SetLoadFields requires contextual analysis that mechanical agents cannot reliably perform.
Applying it incorrectly causes data corruption or useless code:

**Cases where SetLoadFields is WRONG:**
- Before `TransferFields()` — needs all fields; SetLoadFields would corrupt the copy
- Before `Count()` — SQL aggregate, never loads fields; SetLoadFields is meaningless
- Before `Modify()`/`Insert()` — partial loads can lose field data on write-back
- Single-record setup pages — all fields displayed; negligible performance gain

**Cases where SetLoadFields is CORRECT:**
- `FindSet()` in a loop that reads only specific fields (not TransferFields)
- `Get()` followed by reading 1-2 fields from a wide table

**Find (for logging only):** Grep `\.(FindSet|FindFirst|FindLast|Find\(|Get\(|GetBySystemId)` in `src/**/*.Codeunit.al`
**Action:** Log each occurrence. A human reviews the surrounding code context to decide.

### 3. Extensibility: Enums (HIGH — Mechanical)

**Find:** Grep `^enum \d+` in `src/**/*.Enum.al`
**Exclude:** Files where Grep finds `Extensible = true`
**Fix:** Add `Extensible = true;` as first line inside the enum body

```al
// BEFORE
enum 80001 "Climate Zone"
{
    value(0; Temperate) { }
}

// AFTER
enum 80001 "Climate Zone"
{
    Extensible = true;
    value(0; Temperate) { }
}
```

### 4. Extensibility: Labels for Runtime Strings (HIGH — Semi-Automated)

**⚠️ SCOPE:** Only target runtime strings in `Error()`, `Message()`, `Confirm()` calls.
**NEVER** convert `Caption`, `ToolTip`, `AboutTitle`, `AboutText`, or `OptionCaption` properties —
these are automatically extracted to XLIFF translation files by the AL compiler.

**Find:** Grep `(Error|Message|Confirm)\('[^']*'` in `src/**/*.Codeunit.al`, `src/**/*.Page.al`
**Exclude:** Caption/ToolTip/AboutTitle/AboutText property assignments (these are NOT violations)
**Fix:** Extract the inline string to a Label variable, replace with Label reference

```al
// BEFORE — runtime string in Error() call — NEEDS Label
Error('City %1 not found', CityCode);

// AFTER
Error(CityNotFoundErr, CityCode);
// Add to var section:
CityNotFoundErr: Label 'City %1 not found', Comment='%1 = City Code';
```

```al
// NOT a violation — Caption/ToolTip properties are auto-translatable:
Caption = 'General Setup';           // ✓ Already in XLIFF, do NOT convert
ToolTip = 'Specifies the city...';   // ✓ Already in XLIFF, do NOT convert
```

**Requires judgment:** Naming the Label variable, writing the Comment text.

### 5. Error Handling: Error() to ErrorInfo (MEDIUM — Semi-Automated)

Same detection as Labels above. For advanced conversion:

```al
// ErrorInfo with suggested action
if not City.Get(CityCode) then begin
    ErrorInfo.Title := CityNotFoundErr;
    ErrorInfo.Message := StrSubstNo(CityNotFoundDetailMsg, CityCode);
    ErrorInfo.AddAction('Open City List', Codeunit::"City Management", 'OpenCityList');
    Error(ErrorInfo);
end;
```

### 6. UX: AboutTitle/AboutText (LOW — Semi-Automated)

**Find:** Grep `PageType = (List|Card|Document|Worksheet)` in `src/**/*.Page.al`
**Exclude:** Files where Grep finds `AboutTitle`
**Fix:** Add AboutTitle and AboutText properties to the page

```al
page 80001 "City List"
{
    PageType = List;
    SourceTable = City;
    AboutTitle = 'About Cities';
    AboutText = 'Manage realm cities and their geographic data...';
    // ...
}
```

**Requires judgment:** Writing meaningful AboutText descriptions.

### 7. Sustainability: Redundant ToolTips (LOW — Mechanical)

**Find:** Grep `ToolTip = ` in `src/**/*.Page.al`
**Fix:** If the page field ToolTip exactly duplicates the table field ToolTip, remove it (inherited from table)

### 8. Naming: Spaces in Names (HIGH — BREAKING, Human-Approved Only)

**Find:** Grep `^(table|page|codeunit|enum|report|query|xmlport) \d+ ".*\s.*"` in `src/**/*.al`
**Find fields:** Grep `field\(\d+;\s*"[^"]*\s[^"]*"` in `src/**/*.Table.al`
**DO NOT FIX autonomously.** Log violations and wait for human-approved refactoring session.

### 9. Extensibility: Integration Events (MEDIUM — Human Decision Required)

Adding OnBefore/OnAfter event publishers requires architectural judgment.
Mechanical agents cannot distinguish business logic entry points from internal utilities.

**DO NOT FIX autonomously.** Log in improvement-progress.json under `pendingDecisions`.

**Appropriate for events (flag for human review):**
- Public procedures that orchestrate business logic (e.g., `ValidateSalesLine`, `GenerateAlerts`)
- Key data resolution procedures (e.g., `GetEffectiveClimateZone`)
- Table triggers on core master data entities (e.g., City OnInsert)

**NOT appropriate for events (do not flag):**
- Internal caching accessors (e.g., `GetRecordOnce`)
- Pure mathematical/utility functions
- Singleton setup table Init/Insert
- Page triggers (use page extensions instead)

### 10. Data Model / Business Logic (MEDIUM — Human Decision Required)

Text-to-Enum conversions, Setup table design, magic number migration.
**DO NOT FIX autonomously.** Log in improvement-progress.json under `pendingDecisions`.

---

## Parallel Processing

### For Mechanical Fixes: One Agent Per Extension

```
LAUNCH parallel agents (up to 20), one per extension:
  Agent 1: NimbusCoreFoundation — all Table.al files
  Agent 2: NimbusSupply — all Table.al files
  ...
Each agent: Glob → Grep → Fix → Checkpoint
```

### For Semi-Automated Fixes: One Agent Per Module

Smaller scope since each fix needs analysis. One module at a time, reading the review markdown first.

---

## Recommended Phase Order

### Autonomous Agent Phases (mechanical — no judgment required)

| Phase | Category | Type | Priority |
|-------|----------|------|----------|
| 1 | Security: DataClassification | Mechanical | CRITICAL |
| 2 | Extensibility: Enums | Mechanical | HIGH |
| 3 | Sustainability: Redundant ToolTips | Mechanical | LOW |

### Semi-Automated Phases (agent does work, but requires some judgment)

| Phase | Category | Type | Priority |
|-------|----------|------|----------|
| 4 | Extensibility: Labels (runtime strings only) | Semi-Auto | HIGH |
| 5 | Error Handling: Error() to ErrorInfo | Semi-Auto | MEDIUM |
| 6 | UX: AboutTitle/AboutText | Semi-Auto | LOW |

### Human-Reviewed Phases (agent logs violations, human decides)

| Phase | Category | Type | Priority |
|-------|----------|------|----------|
| 7 | Performance: SetLoadFields | Human-Reviewed | HIGH |
| 8 | Extensibility: Integration Events | Human-Reviewed | MEDIUM |
| 9 | Naming Refactoring | BREAKING | HIGH (human session) |
| 10 | Data Model Decisions | Design | MEDIUM (human session) |

---

## Progress Tracking Format

Update `improvement-progress.json` after each extension or every 10-15 files:

```json
{
  "extensions": {
    "NimbusCoreFoundation": {
      "modules": {
        "Setup": {
          "status": "in-progress",
          "issueCount": 39,
          "fixedCount": 5,
          "mechanicalFixes": {
            "completed": ["Add DataClassification to all fields"],
            "pending": ["Add SetLoadFields to Get() calls"]
          },
          "pendingDecisions": ["Design Setup table for magic numbers"],
          "lastUpdated": "2026-02-07"
        }
      }
    }
  }
}
```

---

## Git Commit Protocol

**Branch:** Before starting improvement work, check if already on an improve branch:
```
git branch --show-current
If already on improve/*: stay on it (you are resuming a prior session)
If on main: git checkout -b improve/{category}-{date}
Example: git checkout -b improve/dataclassification-2026-02-07
```

**Commit cadence:** Commit after every extension completed (not every file):
```
git add src/{ExtensionName}/**/*.al .docs/Improving/improvement-progress.json
git commit -m "Add DataClassification to all fields in {ExtensionName}"
```

**Commit message format:**
```
{Action} {Category} in {ExtensionName}

- {count} files modified
- {count} fields updated
```

**Why commit often:**
- If the agent crashes, uncommitted edits across 50+ files are hard to review
- Committed work can be cherry-picked or reverted per-extension
- `git diff` stays manageable for the next agent checking resumability

**Never:** force push, amend previous commits, or commit to main directly.

---

## Rules

1. **Always read before editing** — verify current file state
2. **Always search before fixing** — use Detection Patterns, never guess
3. **Never re-apply fixes** — grep the file for the fix pattern first
4. **Checkpoint every 10-15 files** — update improvement-progress.json
5. **One category per session** — don't mix DataClassification + SetLoadFields
6. **Never create summary files** — only edit source files and update progress.json
7. **Log failures, don't skip silently** — if a file can't be fixed, record why
8. **Don't implement decisions** — log Data Model / Naming items as pendingDecisions
9. **If Edit fails** — add more surrounding context to old_string for uniqueness
10. **If context grows large** — finish current file, checkpoint, stop cleanly

---

## Permissions Required

`.claude/settings.local.json` must include:
```json
"Edit(src/**/*.al)",
"Write(.docs/Improving/*)",
"Edit(.docs/Improving/improvement-progress.json)",
"Bash(git add:*)",
"Bash(git commit:*)",
"Bash(git checkout -b:*)",
"Bash(git status:*)",
"Bash(git diff:*)"
```

Without these, agents will pause at every source file edit or git operation.
