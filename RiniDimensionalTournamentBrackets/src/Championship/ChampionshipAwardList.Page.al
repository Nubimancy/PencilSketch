namespace Nubimancy.Tournament.Championship;

page 53052 ChampionshipAwardList
{
    Caption = 'Championship Awards';
    PageType = List;
    AboutTitle = 'Review Championship Awards';
    AboutText = 'Browse all championship awards issued across tournaments. Track prize purses, belts, trophies, and honorary titles. Use filters to find awards by tournament or fighter.';
    SourceTable = "Championship Award";
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Awards)
            {
                field("Award No."; Rec."Award No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the award number.';
                }
                field("Tournament No."; Rec."Tournament No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the tournament this award was issued for.';
                }
                field("Fighter Contact No."; Rec."Fighter Contact No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fighter who received the award.';
                }
                field("Fighter Name"; Rec."Fighter Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the award recipient.';
                }
                field("Award Type"; Rec."Award Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of award.';
                }
                field("Purse Amount"; Rec."Purse Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the prize purse amount.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the prize purse currency.';
                }
                field("Presentation Date"; Rec."Presentation Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the award presentation date.';
                }
                field(Presented; Rec.Presented)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the award has been formally presented.';
                    StyleExpr = GetPresentedStyle();
                }
                field("Award Description"; Rec."Award Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional details about the award.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(IssueAwards)
            {
                Caption = 'Issue Awards for Tournament';
                ToolTip = 'Issues championship awards for the winner of a specified tournament.';
                ApplicationArea = All;
                Image = Award;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    AwardHandler: Codeunit "Award Issuance Handler";
                    TournamentNoInput: Code[20];
                    EnterTournamentNoLbl: Label 'Enter Tournament No.:';
                begin
                    if not InputBox(EnterTournamentNoLbl, '', TournamentNoInput) then
                        exit;
                    if TournamentNoInput = '' then
                        exit;
                    AwardHandler.IssueAwardsForTournament(TournamentNoInput);
                    CurrPage.Update(false);
                end;
            }
            action(MarkPresented)
            {
                Caption = 'Mark as Presented';
                ToolTip = 'Marks the selected award as formally presented to the fighter.';
                ApplicationArea = All;
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = not Rec.Presented;

                trigger OnAction()
                var
                    AwardHandler: Codeunit "Award Issuance Handler";
                    ChampAward: Record "Championship Award";
                begin
                    ChampAward.Get(Rec."Award No.");
                    AwardHandler.MarkAsPresented(ChampAward);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Navigation)
        {
            action(FilterByTournament)
            {
                Caption = 'Filter by Tournament';
                ToolTip = 'Filter the list to show awards for a specific tournament.';
                ApplicationArea = All;
                Image = Filter;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    TournamentNoFilter: Code[20];
                    EnterTournamentNoLbl: Label 'Enter Tournament No. to filter:';
                begin
                    if not InputBox(EnterTournamentNoLbl, '', TournamentNoFilter) then
                        exit;
                    if TournamentNoFilter <> '' then
                        Rec.SetRange("Tournament No.", TournamentNoFilter)
                    else
                        Rec.SetRange("Tournament No.");
                    CurrPage.Update(false);
                end;
            }
            action(FilterPending)
            {
                Caption = 'Pending Presentation';
                ToolTip = 'Show only awards that have not yet been formally presented.';
                ApplicationArea = All;
                Image = Filter;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    Rec.SetRange(Presented, false);
                    CurrPage.Update(false);
                end;
            }
            action(ClearFilters)
            {
                Caption = 'Clear Filters';
                ToolTip = 'Remove all filters and show all championship awards.';
                ApplicationArea = All;
                Image = ClearFilter;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    Rec.SetRange("Tournament No.");
                    Rec.SetRange(Presented);
                    CurrPage.Update(false);
                end;
            }
        }
    }

    local procedure GetPresentedStyle(): Text
    begin
        if Rec.Presented then
            exit('Favorable');
        exit('Attention');
    end;
}
