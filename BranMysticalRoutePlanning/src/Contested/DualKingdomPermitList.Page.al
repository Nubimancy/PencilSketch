namespace Nubimancy.MysticalRoute.Contested;

/// <summary>
/// List page for managing dual-kingdom permits for contested route crossings.
/// </summary>
page 50033 DualKingdomPermitList
{
    ApplicationArea = 'Nubimancy-Logistics';
    Caption = 'Dual Kingdom Permits';
    PageType = List;
    AboutTitle = 'About Dual Kingdom Permits';
    AboutText = 'Dual Kingdom Permits authorise route crossings through contested territory between two kingdoms. Permit eligibility is governed by the hero''s diplomatic status recorded in the Core Foundation.';
    SourceTable = DualKingdomPermit;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(PermitNo; Rec.PermitNo)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the unique permit number.';
                }
                field(RouteCode; Rec.RouteCode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the route this permit applies to.';
                }
                field(KingdomACode; Rec.KingdomACode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the first kingdom.';
                }
                field(KingdomBCode; Rec.KingdomBCode)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the second kingdom.';
                }
                field(ContestedRouteType; Rec.ContestedRouteType)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the contested territory classification.';
                }
                field(IssueDate; Rec.IssueDate)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the issue date.';
                }
                field(ExpiryDate; Rec.ExpiryDate)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the expiry date.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the permit status.';
                    StyleExpr = StatusStyle;
                }
                field(IssuingAuthority; Rec.IssuingAuthority)
                {
                    ApplicationArea = 'Nubimancy-Logistics';
                    ToolTip = 'Specifies the issuing authority.';
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStatusStyle();
    end;

    var
        StatusStyle: Text;

    local procedure SetStatusStyle()
    begin
        case Rec.Status of
            Rec.Status::Active:
                StatusStyle := 'Favorable';
            Rec.Status::Suspended:
                StatusStyle := 'Attention';
            Rec.Status::Expired:
                StatusStyle := 'Unfavorable';
            Rec.Status::Revoked:
                StatusStyle := 'Unfavorable';
            Rec.Status::PendingRenewal:
                StatusStyle := 'Ambiguous';
            else
                StatusStyle := 'Standard';
        end;
    end;
}
