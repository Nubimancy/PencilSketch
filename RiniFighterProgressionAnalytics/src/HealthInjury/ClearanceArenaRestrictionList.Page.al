namespace Nubimancy.FighterProgression.HealthInjury;

page 54005 ClearanceArenaRestrictionList
{
    ApplicationArea = All;
    Caption = 'Arena Restrictions';
    PageType = ListPart;
    SourceTable = ClearanceArenaRestriction;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(ArenaCode; Rec.ArenaCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena code from which the fighter is restricted.';
                }
                field(RestrictionReason; Rec.RestrictionReason)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reason for restricting the fighter from this arena.';
                }
            }
        }
    }
}
