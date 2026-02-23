namespace Nubimancy.MysticalRoute.Squad;

/// <summary>
/// Card page for managing a single caravan squad and its members.
/// </summary>
page 50030 CaravanSquadCard
{
    ApplicationArea = 'Nubimancy-Logistics';
    Caption = 'Caravan Squad';
    PageType = Card;
    AboutTitle = 'About Caravan Squads';
    AboutText = 'A Caravan Squad groups guild-member captains and crew into a named, base-located unit that can be assigned to routes. Use this page to manage squad composition, captain assignment, and active status.';
    SourceTable = CaravanSquad;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(SquadNo; Rec.SquadNo)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the unique identifier for this caravan squad.';
                }
                field(SquadName; Rec.SquadName)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the name of the caravan squad.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies whether this squad is currently active and available for route assignment.';
                }
                field(FormationDate; Rec.FormationDate)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the date this squad was formed.';
                }
            }
            group(BaseAndLeadership)
            {
                Caption = 'Base & Leadership';

                field(BaseLocationCode; Rec.BaseLocationCode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the home base location for this squad.';
                }
                field(CaptainGuildCode; Rec.CaptainGuildCode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the guild this squad captain belongs to.';
                }
                field(CaptainMemberNo; Rec.CaptainMemberNo)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the guild member who leads this squad.';
                }
            }
            group(AdditionalInfo)
            {
                Caption = 'Additional Info';

                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies additional notes about this squad.';
                    MultiLine = true;
                }
            }
        }
        area(FactBoxes)
        {
            part(SquadMembersPart; CaravanSquadMembersSubpage)
            {
                ApplicationArea = 'Nubimancy-Logistics';
                SubPageLink = SquadNo = field(SquadNo);
                Caption = 'Squad Members';
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActivateSquad)
            {
                ApplicationArea = 'Nubimancy-Logistics';
                Caption = 'Activate';
                ToolTip = 'Marks this squad as active and available for route assignment.';
                Image = Approve;
                Enabled = not Rec.Active;

                trigger OnAction()
                begin
                    Rec.Validate(Active, true);
                    Rec.Modify(true);
                end;
            }
            action(DeactivateSquad)
            {
                ApplicationArea = 'Nubimancy-Logistics';
                Caption = 'Deactivate';
                ToolTip = 'Marks this squad as inactive. The squad will not appear for route assignment.';
                Image = Cancel;
                Enabled = Rec.Active;

                trigger OnAction()
                begin
                    Rec.Validate(Active, false);
                    Rec.Modify(true);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
                actionref(ActivateSquad_Promoted; ActivateSquad) { }
                actionref(DeactivateSquad_Promoted; DeactivateSquad) { }
            }
        }
    }
}
