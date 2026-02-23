namespace Nubimancy.MysticalRoute.Migration;

/// <summary>
/// List page for reviewing active creature migration alerts received from
/// WeltinaMultiHabitatManagement. Surface this page as a FactBox on Route Card
/// so route planners see live migration corridor hazards alongside their route data.
/// </summary>
page 50012 CreatureMigrationAlertList
{
    Caption = 'Creature Migration Alerts';
    PageType = List;
    SourceTable = "Creature Migration Alert";
    ApplicationArea = 'Nubimancy-Logistics';
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(AlertLines)
            {
                field(AlertNo; Rec."Alert No.")
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the unique alert number.';
                }
                field(Species; Rec.Species)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the species code of the migrating creature population.';
                }
                field(CorridorFrom; Rec."Corridor From")
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the origin location of the migration corridor.';
                }
                field(CorridorTo; Rec."Corridor To")
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the destination location of the migration corridor.';
                }
                field(Severity; Rec.Severity)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    StyleExpr = SeverityStyle;
                    ToolTip = 'Specifies the hazard severity (1 = minor, 5 = critical).';
                }
                field(MigrationDate; Rec."Migration Date")
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the date of the migration event.';
                }
                field(RouteCode; Rec."Route Code")
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the route affected by this migration corridor, if identified.';
                }
                field(Acknowledged; Rec.Acknowledged)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies whether a route planner has reviewed this alert.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies additional context for route planners.';
                }
                field(ReceivedDateTime; Rec."Received Date/Time")
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies when this alert was received from Weltina''s system.';
                }
            }
        }
        area(FactBoxes)
        {
        }
    }

    actions
    {
        area(Processing)
        {
            action(Acknowledge)
            {
                Caption = 'Acknowledge';
                ApplicationArea = 'Nubimancy-Logistics';
                Image = Approve;
                ToolTip = 'Mark the selected migration alert as acknowledged by a route planner.';

                trigger OnAction()
                begin
                    Rec.Acknowledged := true;
                    Rec.Modify(true);
                end;
            }
        }
        area(Navigation)
        {
            action(OpenAll)
            {
                Caption = 'Show All Alerts';
                ApplicationArea = 'Nubimancy-Logistics';
                Image = List;
                RunObject = page CreatureMigrationAlertList;
                ToolTip = 'Opens the full list of creature migration alerts.';
            }
        }
    }

    var
        SeverityStyle: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec.Severity of
            5:
                SeverityStyle := 'Unfavorable';
            4:
                SeverityStyle := 'Attention';
            3:
                SeverityStyle := 'Ambiguous';
            else
                SeverityStyle := 'None';
        end;
    end;
}
