namespace Nubimancy.CoreFoundation.Hero;

/// <summary>
/// List page for managing hero diplomatic standing per kingdom.
/// Used by permit-access logic to evaluate contested route eligibility.
/// </summary>
page 80055 HeroDiplomaticStatusList
{
    ApplicationArea = 'Nubimancy-Core';
    Caption = 'Hero Diplomatic Status';
    PageType = List;
    AboutTitle = 'About Hero Diplomatic Status';
    AboutText = 'Records the diplomatic standing of each hero in each kingdom. The status level and neutral flag are read by the customs processing engine and contested route permit logic to determine access eligibility and processing time adjustments.';
    SourceTable = HeroDiplomaticStatus;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(HeroCode; Rec.HeroCode)
                {
                    ApplicationArea = 'Nubimancy-Core';
                    ToolTip = 'Specifies the hero.';
                }
                field(KingdomCode; Rec.KingdomCode)
                {
                    ApplicationArea = 'Nubimancy-Core';
                    ToolTip = 'Specifies the kingdom.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = 'Nubimancy-Core';
                    ToolTip = 'Specifies the diplomatic status level.';
                    StyleExpr = StatusStyle;
                }
                field(NeutralStatus; Rec.NeutralStatus)
                {
                    ApplicationArea = 'Nubimancy-Core';
                    ToolTip = 'Specifies whether the hero holds neutral status in this kingdom.';
                }
                field(RecognisedSince; Rec.RecognisedSince)
                {
                    ApplicationArea = 'Nubimancy-Core';
                    ToolTip = 'Specifies the date this status was recognised.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Core';
                    ToolTip = 'Specifies additional context.';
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
            Rec.Status::FullAmbassador, Rec.Status::FriendlyAlly:
                StatusStyle := 'Favorable';
            Rec.Status::Neutral, Rec.Status::Recognised:
                StatusStyle := 'Ambiguous';
            Rec.Status::Tolerated:
                StatusStyle := 'Attention';
            Rec.Status::Unrecognised, Rec.Status::Unknown:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Standard';
        end;
    end;
}
