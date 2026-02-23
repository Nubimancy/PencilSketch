namespace Nubimancy.MysticalRoute.Squad;

/// <summary>
/// List page for browsing and managing all caravan squads.
/// </summary>
page 50031 CaravanSquadList
{
    ApplicationArea = 'Nubimancy-Logistics';
    Caption = 'Caravan Squads';
    PageType = List;
    AboutTitle = 'About Caravan Squads';
    AboutText = 'Caravan Squads group guild captains and crew into named, base-located units. Each active route can reference a squad, enabling nearest-squad routing and guard assignment workflows.';
    SourceTable = CaravanSquad;
    CardPageId = CaravanSquadCard;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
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
                field(BaseLocationCode; Rec.BaseLocationCode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the home base location for this squad.';
                }
                field(CaptainMemberNo; Rec.CaptainMemberNo)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the guild member who leads this squad.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies whether this squad is currently active.';
                    StyleExpr = ActiveStyle;
                }
                field(FormationDate; Rec.FormationDate)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the date this squad was formed.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(NewSquad)
            {
                ApplicationArea = 'Nubimancy-Logistics';
                Caption = 'New Squad';
                ToolTip = 'Creates a new caravan squad.';
                Image = New;
                RunObject = page CaravanSquadCard;
                RunPageMode = Create;
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';
                actionref(NewSquad_Promoted; NewSquad) { }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetActiveStyle();
    end;

    var
        ActiveStyle: Text;

    local procedure SetActiveStyle()
    begin
        if Rec.Active then
            ActiveStyle := 'Favorable'
        else
            ActiveStyle := 'Unfavorable';
    end;
}
