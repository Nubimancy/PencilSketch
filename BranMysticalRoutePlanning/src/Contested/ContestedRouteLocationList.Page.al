namespace Nubimancy.MysticalRoute.Contested;

/// <summary>
/// List page for managing named contested territory locations.
/// Locations define the named areas (e.g. Ashen Marches, Coral Straits) that route segments
/// may cross and that require Dual Kingdom Permits.
/// </summary>
page 50039 ContestedRouteLocationList
{
    ApplicationArea = 'Nubimancy-Logistics';
    Caption = 'Contested Route Locations';
    PageType = List;
    AboutTitle = 'About Contested Route Locations';
    AboutText = 'Contested Route Locations are named territories claimed or disputed by two kingdoms. Assign them to route segments to trigger permit checks and conflict warnings during route planning.';
    SourceTable = ContestedRouteLocation;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(LocationCode; Rec.LocationCode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the unique code identifying this contested territory location.';
                }
                field(LocationName; Rec.LocationName)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the common name of this contested territory.';
                }
                field(KingdomACode; Rec.KingdomACode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the first kingdom that lays claim to or borders this contested location.';
                }
                field(KingdomBCode; Rec.KingdomBCode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the second kingdom that lays claim to or borders this contested location.';
                }
                field(ContestedRouteType; Rec.ContestedRouteType)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the type of contested status for this location.';
                }
                field(ActiveConflict; Rec.ActiveConflict)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies whether this location is currently under active conflict.';
                    StyleExpr = ConflictStyle;
                }
                field(ConflictStartDate; Rec.ConflictStartDate)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the date on which the conflict or disputed status began.';
                }
                field(RequiredPermitNo; Rec.RequiredPermitNo)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the Dual Kingdom Permit required to traverse this contested location.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies additional context about this contested location.';
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetConflictStyle();
    end;

    var
        ConflictStyle: Text;

    local procedure SetConflictStyle()
    begin
        if Rec.ActiveConflict then
            ConflictStyle := 'Unfavorable'
        else
            ConflictStyle := 'Favorable';
    end;
}
