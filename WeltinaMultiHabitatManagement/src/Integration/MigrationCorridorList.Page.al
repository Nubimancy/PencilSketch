namespace Nubimancy.MultiHabitat.Integration;

/// <summary>
/// List page for managing creature migration corridors. Inserting or modifying a
/// corridor automatically fires the migration event so BranMysticalRoutePlanning
/// receives hazard flags on affected routes without manual coordination.
/// </summary>
page 58033 MigrationCorridorList
{
    ApplicationArea = 'Nubimancy-Conservation';
    Caption = 'Migration Corridors';
    PageType = List;
    SourceTable = MigrationCorridor;
    UsageCategory = Administration;
    AboutTitle = 'About Migration Corridors';
    AboutText = 'Records active creature migration corridors. Saving a corridor automatically notifies Bran''s route planning system, creating hazard flags on routes that pass through the corridor.';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(CorridorCode; Rec.CorridorCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique corridor code.';
                }
                field(SpeciesCode; Rec.SpeciesCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the species undergoing migration.';
                }
                field(CorridorFrom; Rec.CorridorFrom)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the corridor origin location.';
                }
                field(CorridorTo; Rec.CorridorTo)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the corridor destination location.';
                }
                field(Severity; Rec.Severity)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies hazard severity: 1 (minor) to 5 (critical).';
                    StyleExpr = SeverityStyle;
                }
                field(MigrationDate; Rec.MigrationDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date the migration was observed or updated.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies free-text context for route planners.';
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetSeverityStyle();
    end;

    var
        SeverityStyle: Text;

    local procedure SetSeverityStyle()
    begin
        case true of
            Rec.Severity >= 4:
                SeverityStyle := 'Unfavorable';
            Rec.Severity = 3:
                SeverityStyle := 'Attention';
            else
                SeverityStyle := 'Favorable';
        end;
    end;
}
