# Agentic Review Instructions: Business Central Extensions

---
## ⚠️ **CRITICAL: Context Compaction Protocol**

**BEFORE proceeding after any context compaction/summarization:**
1. **Re-read this entire instruction file** to minimize drift from original guidelines
2. **Re-read [.docs/review.json](.docs/review.json)** to restore state awareness
3. **Verify your current module/extension status** before continuing work
4. **Do NOT rely on summarized context alone** - always refresh from source files

---

## Mission
Review 701 AL files across 20 Business Central extensions for architectural compliance and quality issues.

## Configuration Files
- **Worklist**: [.docs/review.json](.docs/review.json) - 20 extensions, 9 review categories, finding templates
- **Standards**: [.docs/ArchitecturePlanning.md](.docs/ArchitecturePlanning.md) - Naming, architecture, coding standards
- **Output**: [.docs/Reviews](.docs/Reviews/) - Per-extension, per-module markdown reports

## Source Code Location
All AL source files are organized by extension in `src/` directories matching extension names:
- Pattern: `src/{ModuleName}/*.al`
- Example: `src/Communication/*.al` for Communication module files
- Use `Glob` to discover files: `Glob pattern="src/{ModuleName}/*.al"`

## High-Efficiency Processing Strategy

### Rule 1: One Extension, One Module at a Time
- Focus on single module context (typically 3-15 files)
- Complete all review categories for that module before moving to next
- Update [.docs/review.json](.docs/review.json) status as you go

### Rule 2: Parallel Review Categories per Module
For each module, launch **parallel specialized agents** for each review category:

1. **naming** - Object/field/file naming compliance (ArchitecturePlanning.md lines 851-906)
2. **dataModel** - Enum vs Text, Setup tables vs hardcoded values
3. **businessLogic** - Magic numbers, hardcoded thresholds (should be setup-driven)
4. **performance** - SetLoadFields, SIFT, CalcFields, loops, telemetry
5. **security** - Permission sets, data classification, IsTemporary
6. **errorHandling** - ErrorInfo patterns, suggested actions, Labels
7. **extensibility** - Events, interfaces, Extensible enums, Labels for translation
8. **ux** - Page design, FactBoxes, AboutTitle/AboutText, promoted actions
9. **Sustainability** - Code comments, documentation, non-redundant tooltips

### Rule 3: Pattern-Based Detection (Not Line-by-Line)
Use targeted searches rather than reading every line:

**Naming violations:**
- `Grep` for `table \d+ ".*\s.*"` (spaces in object names)
- `Grep` for `field\(\d+; ".*[0-9\s].*"; ` (spaces/numbers in field names)
- Check file naming via `Glob` pattern matching

**DataModel issues:**
- `Grep` for `field.*: Text\[` to find Text fields that should be Enums
- Search for `'.*'` string literals in table field assignments
- Look for missing Setup table references

**BusinessLogic issues:**
- `Grep` for numeric literals in conditional logic: `if .* > \d+` or `threshold.*:=.*\d+`
- Identify hardcoded business rules

**Performance issues:**
- `Grep` for `\.FindSet\(\)` or `\.Find\(` without preceding `SetLoadFields`
- Search for `Count`, `Sum` operations without SIFT keys
- Look for loops with repeated `Get()` calls

**Security issues:**
- Check for permission set XML files per extension
- `Grep` for `DataClassification = ` to find missing classifications

**ErrorHandling issues:**
- `Grep` for `Error\(` to find legacy error patterns
- Check for ErrorInfo usage patterns

**Extensibility issues:**
- `Grep` for user-facing text without `Label` keyword
- Search for missing event publishers in key procedures

**UX issues:**
- Check pages for `AboutTitle`, `AboutText` properties
- Review field promotion and FactBox usage

### Rule 4: Smart Output Format
Output findings to [.docs/Reviews/{ExtensionName}-{ModuleName}.md](.docs/Reviews/{ExtensionName}-{ModuleName}.md):

```markdown
# {ExtensionName} - {ModuleName} Review
**Date**: YYYY-MM-DD
**File Count**: N
**Status**: {not-started|in-progress|completed}

## Summary
- Total Issues: N
- High Severity: N
- Medium Severity: N
- Low Severity: N

## Findings by Category

### naming (N issues)
- **[{severity}]** {title} - `{filepath}:{lineNumber}`
  - {description}

### dataModel (N issues)
...

## Files Reviewed
- [filename.al](../path/to/file.al)
- ...

## Notes
{Any module-specific observations}
```

### Rule 5: Progress Tracking
Update [.docs/review.json](.docs/review.json) after each module:
- Set module `"status": "in-progress"` when starting
- Set module `"status": "completed"` when done
- Add any critical notes to `"notes"` field
- Populate `"findings"` array with issue counts per category

### Rule 6: Prioritization Hints
From review.json notes:
- NimbusExhibition/CRM has known hardcoded text issue (line 57)
- Start with smaller modules (2-4 files) to validate approach
- Foundation modules (Setup, Integration) often have cross-cutting patterns

## Expected Agent Workflow

```
FOR each extension IN review.json:
  FOR each module IN extension.modules:
    1. UPDATE review.json: module.status = "in-progress"
    2. READ all files in module (typically 3-15 files)
    3. LAUNCH 9 parallel review category agents
    4. COLLECT findings from all agents
    5. WRITE .docs/Reviews/{Extension}-{Module}.md
    6. UPDATE review.json: module.status = "completed", findings = [...]
    7. MOVE to next module
```

## Anti-Patterns to Avoid
- Don't read files sequentially - use parallel agents
- Don't do full file reads when Grep/Glob suffice
- Don't review all 9 categories serially - parallelize
- Don't skip updating review.json status
- Don't create generic findings - be specific with file:line references

## Error Handling & Resilience
- **If a module fails:** Log error in review.json notes field, mark status as "error", continue to next module
- **If file not found:** Note in review markdown, don't stop processing
- **Checkpoint frequently:** Update review.json after EVERY module completion
- **Resumable:** Always check review.json for "completed" status before processing a module

## Success Metrics
- All 701 files reviewed
- All 20 extensions completed
- All findings documented with file:line specificity
- review.json updated with completion status
- Consistent finding quality across all modules
