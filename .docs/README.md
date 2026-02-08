# 🤖 Agentic Development Workflow
*Long-Running AI-Driven Development Across 38 Applications*

---

## 🎯 **Overview**

This folder contains the orchestration system for building the NubimancyPencilSketch ecosystem using **long-running agentic development**. The project demonstrates AI-assisted development at scale across hundreds of files, using a structured three-phase approach.

---

## 📋 **The Three-Phase Agentic Cycle**

### **🔨 Phase 1: Building**
*Location: [`.docs/Building/`](Building/)*

**Purpose:** Generate the initial implementation of all 38 applications

**Key Components:**
- **Instructions:** [`build-sketch.instructions.md`](Building/build-sketch.instructions.md) - Detailed agent guidelines for autonomous development
- **Tracking:** [`build-progress.json`](Building/build-progress.json) - Phase completion status across all 19 main applications
- **Progress Script:** [`Get-BuildProgress.ps1`](Building/Get-BuildProgress.ps1) - PowerShell script to identify next actionable tasks

**Agent Workflow:**
1. Run `Get-BuildProgress.ps1` to identify unblocked tasks
2. Select from "Next Actionable Tasks" (respects dependency chains)
3. Read phase specification from hero-specific markdown files
4. Implement AL code following architectural standards
5. Update `build-progress.json` with completion status

**Organization:**
- **AppSource Specs:** `appsource/` folder - Foundation applications (Nimbus Core, Supply, Exhibition, Manufacturing)
- **Hero Specs:** `bran/`, `rini/`, `weltina/`, `delyra/`, `thorin/` - PTE extension specifications
- **Dependency Management:** Progress script ensures work respects cross-module dependencies

---

### **🔍 Phase 2: Reviewing (Verification)**
*Location: [`.docs/Reviewing/`](Reviewing/)*

**Purpose:** Comprehensive quality assurance across 9 architectural categories

**Key Components:**
- **Instructions:** [`review-agentic-work.instructions.md`](Reviewing/review-agentic-work.instructions.md) - Review protocols and patterns
- **Tracking:** [`review.json`](Reviewing/review.json) - Module-by-module review status across 20 extensions
- **Reports:** [`ByModule/`](Reviewing/ByModule/) - Per-extension, per-module markdown reports with findings

**Review Categories:**
1. **Naming** - Object/field/file naming compliance
2. **Data Model** - Enum vs Text, Setup tables vs hardcoded values
3. **Business Logic** - Magic numbers, hardcoded thresholds
4. **Performance** - SetLoadFields, SIFT, CalcFields optimization
5. **Security** - Permission sets, data classification
6. **Error Handling** - ErrorInfo patterns, suggested actions
7. **Extensibility** - Events, interfaces, labels for translation
8. **UX** - Page design, FactBoxes, promoted actions
9. **Sustainability** - Code comments, documentation, tooltips

**Agent Workflow:**
1. Select extension and module from `review.json`
2. Launch parallel specialized agents per review category
3. Use pattern-based detection (grep searches, not line-by-line reading)
4. Generate markdown reports in `ByModule/` with specific findings
5. Update `review.json` with completion status

---

### **⚡ Phase 3: Improving (Applying Verification)**
*Location: [`.docs/Improving/`](Improving/)*

**Purpose:** Systematically apply review findings to improve code quality

**Key Components:**
- **Instructions:** [`improvement-instructions.md`](Improving/improvement-instructions.md) - Improvement protocols and tool constraints
- **Tracking:** [`improvement-progress.json`](Improving/improvement-progress.json) - Category-by-category improvement status
- **Progress Script:** [`Get-ImprovementProgress.ps1`](Improving/Get-ImprovementProgress.ps1) - Identify next improvements to apply
- **Checklist:** [`improvement-checklist.md`](Improving/improvement-checklist.md) - High-level improvement tracking

**Agent Workflow:**
1. Run `Get-ImprovementProgress.ps1` to see completion statistics
2. Select category (e.g., "naming", "dataModel", "performance")
3. Read review reports from `ByModule/` for that category
4. Apply fixes using dedicated file edit tools
5. Update `improvement-progress.json` with completion status
6. Commit changes in logical batches

**Special Phases:**
- **Phase Inventories:** Cross-cutting architectural decisions (e.g., [`Phase8-IntegrationEvents-Inventory.md`](Improving/Phase8-IntegrationEvents-Inventory.md))
- **Implementation Guides:** Detailed guidance for complex improvements (e.g., [`Phase10b-Implementation-Instructions.md`](Improving/Phase10b-Implementation-Instructions.md))

---

## 🎨 **The Orchestration Pattern**

### **Core Components of Each Phase**

```
📁 Phase Folder (Building | Reviewing | Improving)
├── 📄 {phase}-instructions.md      ← Detailed agent guidance
├── 📄 {phase}-progress.json        ← Machine-readable status tracking
├── 📄 Get-{Phase}Progress.ps1      ← Progress reporting & next task identification
└── 📁 {Outputs}                     ← Generated artifacts (specs, reports, etc.)
```

### **Key Design Principles**

1. **Stateful Progress Tracking** - JSON files enable agents to pick up where they left off
2. **PowerShell Orchestration** - Scripts provide human-readable status and identify next work
3. **Instruction-Driven Development** - Comprehensive markdown instructions minimize agent drift
4. **Parallel Work Streams** - Multiple review categories or build phases can progress simultaneously
5. **Dependency Management** - Progress scripts respect cross-module dependencies
6. **Pattern-Based Detection** - Use grep/glob searches instead of reading entire files

---

## 📊 **Project Scale**

**Applications:**
- 19 Production Applications (4 AppSource-style + 15 PTEs)
- 19 Test Applications (proper "good citizen" development)
- **Total: 38 Applications**

**Source Code:**
- 700+ AL source files
- 108 modules across 20 extensions
- Object ranges 50,000-83,799

**Quality Categories:**
- 9 architectural review dimensions
- 114 implementation phases (Building)
- Module-by-module tracking (Reviewing & Improving)

---

## 🚀 **Benefits of This Approach**

### **For AI Agents:**
- Clear, resumable workflows
- Machine-readable progress tracking
- Reduced context drift with comprehensive instructions
- Efficient work identification through scripts

### **For Human Developers:**
- Visibility into AI progress at any time
- Structured outputs (reports, organized files)
- Clear audit trail of what's been built/reviewed/improved
- Easy handoff between agents or sessions

### **For the Project:**
- Systematic coverage of all quality dimensions
- Reproducible development process
- Scalable to large codebases (38 apps, 700+ files)
- Demonstrates real-world AI-assisted development patterns

---

## 🎓 **Educational Value**

This orchestration system serves as a **reference implementation** for:

- **Long-running agentic development** at scale
- **Quality assurance automation** with AI agents
- **Structured improvement workflows** with progress tracking
- **Dependency-aware task scheduling** for complex projects
- **Parallel work coordination** across multiple review dimensions

The patterns demonstrated here are applicable to any large-scale software development project seeking to leverage AI assistance effectively.

---

*This folder is both the engine driving Phase 1 development AND a demonstration of production-grade AI orchestration patterns.*
