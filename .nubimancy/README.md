# 🧙‍♂️ Nubimancy Development Guidelines
*Phase 1 Development Rules & Standards for the 38-App Magical Business Ecosystem*

---

## 🎯 **Purpose**
This directory contains development guidelines, coding standards, and architectural rules for building the Nubimancy business applications. These rules ensure consistency across all 38 applications and enable effective AI-assisted development.

---

## 📋 **When Creating New Objects**

### **📁 File Naming Conventions**
- **Directory Structure**: Use `src/[Module]` architecture aligned with namespaces
  - **AppSource Apps**: `src/Core/`, `src/Supply/`, `src/Exhibition/`, `src/Manufacturing/`
  - **Hero PTEs**: `src/Logistics/`, `src/Tournaments/`, `src/Conservation/`, `src/Hospitality/`
- **File Naming Pattern**: `<ObjectNameShort>.<ObjectTypeShortPascalCase>.al`
  - **Tables**: `City.Table.al`, `CaravanRoute.Table.al`, `TournamentBracket.Table.al`
  - **Pages**: `CityList.Page.al`, `CityCard.Page.al`, `CaravanRouteCard.Page.al`
  - **Codeunits**: `CityRegistrationMgt.Codeunit.al`, `RouteCalculation.Codeunit.al`
  - **Reports**: `CaravanManifest.Report.al`, `TournamentResults.Report.al`
- **Module Alignment**: Keep file organization consistent with namespace structure
  - Files in `src/Core/` use `namespace Nimbus.Core.Foundation`
  - Files in `src/Logistics/` use `namespace Bran.Logistics`

### **🏷️ Object Naming Conventions**
- **Use AL Namespaces**: Modern namespace approach instead of prefixes
  - **AppSource Apps**: `namespace Nimbus.Core.Foundation`, `namespace Nimbus.Supply`, etc.
  - **Hero PTEs**: `namespace Bran.Logistics`, `namespace Rini.Tournaments`, etc.
- **Tables**: Use clean, descriptive business names within namespace
  - Example: `City`, `CaravanRoute`, `TournamentBracket`
- **Pages**: Follow BC standard patterns with clear business context
  - List Pages: `[Entity] List` (e.g., `City List`, `Caravan Route List`)
  - Card Pages: `[Entity] Card` (e.g., `City Card`, `Tournament Bracket Card`)
- **Codeunits**: Use action-oriented names describing business processes
  - Example: `CityRegistrationMgt`, `RouteCalculation`, `TournamentScheduling`

### **🎭 Business Context Integration**
- **Always consider the hero's business needs** when designing functionality
- **Reference world-building elements** (cities, guilds, magical processes) in object descriptions
- **Maintain consistency** with the established magical business universe

### **🔧 Technical Standards**
- **Object ID Management**: Use Object ID Ninja MCP for automatic ID allocation (when MCP server is working)
  - **MCP Server**: `objid` in STANDARD mode (https://github.com/SShadowS/al-objid-mcp-server)
  - **ID Allocation**: Use `allocate_id` tool to get next available ID for each application
  - **Range Compliance**: All `.objidconfig` files are properly set up with allocated ranges from ArchitecturePlanning.md
  - **Fallback**: If MCP server has issues, manually allocate IDs within the defined ranges
  - **No Random IDs**: Always use IDs within the application's allocated range (50k-99k)
- **Dependencies**: Only reference allowed internalsVisibleTo applications
- **Testing**: Every main app object should have corresponding test coverage

### **📖 Documentation Requirements**
- **Object descriptions** should explain both technical function and business purpose
- **Include hero context** where relevant (e.g., "Supports Bran's caravan route optimization")
- **Reference integration points** with other applications when applicable

---

## 🔮 **AI Agent Guidelines**

### **Context Awareness**
- Always reference the current hero's business domain when creating objects
- Consider cross-hero integrations and shared PTE components
- Maintain architectural consistency with the AppSource foundation layers

### **Development Patterns**
- Follow established BC development best practices
- Use meaningful variable and procedure names that reflect magical business concepts
- Implement proper error handling with user-friendly messages

---

## 📂 **File Organization**
```
.nubimancy/
├── README.md                    # This file - core development guidelines
├── [Future expansion areas:]
├── CODING-STANDARDS.md          # Detailed AL coding patterns
├── OBJECT-DESIGN-RULES.md       # Business Central object design guidelines
├── INTEGRATION-PATTERNS.md      # Cross-app communication standards
└── templates/                   # Reusable code templates
```

---

## 🚀 **Getting Started**
1. Review the [ArchitecturePlanning.md](https://github.com/Nubimancy/Knowledge/blob/main/ArchitecturePlanning.md) for context
2. Check object ID ranges for your target application
3. Follow naming conventions and business context guidelines
4. Implement with proper testing and documentation

---

*This is a living document that will evolve as we develop the Phase 1 applications. Add new rules and patterns as they emerge from development experience.*
