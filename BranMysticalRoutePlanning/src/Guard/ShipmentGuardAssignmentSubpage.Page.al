namespace Nubimancy.MysticalRoute.Guard;

/// <summary>
/// Subpage listing guard assignments for a shipment.
/// Embed on a shipment card to display the full defensive complement — both personnel and magical protection.
/// Filter by ShipmentNo when embedding via SubPageLink.
/// </summary>
page 50038 ShipmentGuardAssignmentSubpage
{
    ApplicationArea = 'Nubimancy-Logistics';
    Caption = 'Guard Assignments';
    PageType = ListPart;
    SourceTable = ShipmentGuardAssignment;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(GuardLines)
            {
                field(AssignmentNo; Rec.AssignmentNo)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the unique identifier for this guard assignment.';
                }
                field(GuildCode; Rec.GuildCode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the guild the assigned guard belongs to.';
                }
                field(GuildMemberNo; Rec.GuildMemberNo)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the guild member acting as guard on this shipment.';
                }
                field(Role; Rec.Role)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the guard role for this assignment.';
                }
                field(MagicalDefenseType; Rec.MagicalDefenseType)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the type of magical protection this guard brings to the shipment.';
                }
                field(AssignedDate; Rec.AssignedDate)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the date this guard was assigned to the shipment.';
                }
                field(SquadNo; Rec.SquadNo)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the caravan squad this guard belongs to, if applicable.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies additional notes about this guard assignment.';
                }
            }
        }
    }
}
