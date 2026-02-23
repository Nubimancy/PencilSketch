namespace Nubimancy.AleQuality.Brewery;

page 62056 ExclusivityArrangementSubpage
{
    ApplicationArea = 'Nubimancy-Distribution';
    Caption = 'Exclusivity Arrangements';
    PageType = ListPart;
    SourceTable = ExclusivityArrangement;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(ArrangementNo; Rec.ArrangementNo)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the arrangement number.';
                }
                field(ExclusivityType; Rec.ExclusivityType)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies whether this is a Full, Regional, or Category exclusivity.';
                }
                field(AleCategory; Rec.AleCategory)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the ale category covered by this exclusivity.';
                }
                field(Territory; Rec.Territory)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the territory where exclusivity applies.';
                }
                field(EffectiveDate; Rec.EffectiveDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the date this exclusivity arrangement becomes effective.';
                }
                field(ExpiryDate; Rec.ExpiryDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the date this exclusivity arrangement expires.';
                }
                field(CompetingVendorRestriction; Rec.CompetingVendorRestriction)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies competing vendors or categories barred from sourcing the same ale in this territory.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the current status of this exclusivity arrangement.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CheckConflicts)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Check for Conflicts';
                Image = Warning;
                ToolTip = 'Validate that active sourcing contracts do not violate this exclusivity arrangement.';

                trigger OnAction()
                var
                    ExclusivityConflictChecker: Codeunit ExclusivityConflictChecker;
                begin
                    ExclusivityConflictChecker.CheckArrangement(Rec);
                end;
            }
        }
    }
}
