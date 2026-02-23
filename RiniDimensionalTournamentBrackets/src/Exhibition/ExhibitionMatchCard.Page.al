namespace Nubimancy.Tournament.Exhibition;

using Nubimancy.Tournament.Arena;

page 53051 ExhibitionMatchCard
{
    Caption = 'Exhibition Match';
    PageType = Card;
    AboutTitle = 'Manage an Exhibition Match';
    AboutText = 'Record the details of a non-sanctioned exhibition match, including fighters, arena, date, and — for charity events — the fundraising target, actual amount raised, and beneficiary.';
    SourceTable = "Exhibition Match";
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Exhibition No."; Rec."Exhibition No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the exhibition match number.';
                }
                field("Exhibition Type"; Rec."Exhibition Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of exhibition match.';

                    trigger OnValidate()
                    begin
                        SetFundraisingVisibility();
                        CurrPage.Update(false);
                    end;
                }
                field("Arena Code"; Rec."Arena Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena where the exhibition match takes place.';
                }
                field("Event Date"; Rec."Event Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the exhibition match.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the exhibition match.';
                }
                field("Linked Event No."; Rec."Linked Event No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Nimbus Exhibition event associated with this exhibition match.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional details about the exhibition match.';
                    MultiLine = true;
                }
            }
            group(Fighters)
            {
                Caption = 'Fighters';

                group(FighterAGroup)
                {
                    Caption = 'Fighter A';
                    ShowCaption = false;

                    field("Fighter A Contact No."; Rec."Fighter A Contact No.")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies Fighter A contact record.';
                    }
                    field("Fighter A Name"; Rec."Fighter A Name")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies Fighter A name.';
                    }
                }
                group(FighterBGroup)
                {
                    Caption = 'Fighter B';
                    ShowCaption = false;

                    field("Fighter B Contact No."; Rec."Fighter B Contact No.")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies Fighter B contact record.';
                    }
                    field("Fighter B Name"; Rec."Fighter B Name")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies Fighter B name.';
                    }
                }
            }
            group(Fundraising)
            {
                Caption = 'Fundraising';
                Visible = ShowFundraising;

                field("Fundraising Target"; Rec."Fundraising Target")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the target fundraising amount for charity exhibition matches.';
                }
                field("Fundraising Actual"; Rec."Fundraising Actual")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual amount raised from this exhibition match.';
                }
                field(Beneficiary; Rec.Beneficiary)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the charity or organisation that benefits from fundraising proceeds.';
                }
            }
            group(Sponsorship)
            {
                Caption = 'Sponsorship';
                Visible = ShowSponsor;

                field("Sponsor Name"; Rec."Sponsor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the corporate sponsor for this exhibition match.';
                }
            }
        }
        area(FactBoxes)
        {
            part(ExhibitionFundraisingFactBox; "Exhibition Fundraising FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Exhibition No." = field("Exhibition No.");
                Visible = ShowFundraising;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Confirm)
            {
                Caption = 'Confirm Match';
                ToolTip = 'Confirms the exhibition match and marks it as ready to proceed.';
                ApplicationArea = All;
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = Rec.Status = Rec.Status::Draft;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Confirmed;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(StartMatch)
            {
                Caption = 'Start Match';
                ToolTip = 'Marks the exhibition match as in progress.';
                ApplicationArea = All;
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = Rec.Status = Rec.Status::Confirmed;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::InProgress;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(CompleteMatch)
            {
                Caption = 'Complete Match';
                ToolTip = 'Marks the exhibition match as completed.';
                ApplicationArea = All;
                Image = Completed;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = Rec.Status = Rec.Status::InProgress;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Completed;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(CancelMatch)
            {
                Caption = 'Cancel Match';
                ToolTip = 'Cancels the exhibition match.';
                ApplicationArea = All;
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = Rec.Status in [Rec.Status::Draft, Rec.Status::Confirmed];

                trigger OnAction()
                var
                    CancelConfirmQst: Label 'Are you sure you want to cancel this exhibition match?';
                begin
                    if not Confirm(CancelConfirmQst) then
                        exit;
                    Rec.Status := Rec.Status::Cancelled;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
        }
    }

    var
        ShowFundraising: Boolean;
        ShowSponsor: Boolean;

    trigger OnAfterGetRecord()
    begin
        SetFundraisingVisibility();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        SetFundraisingVisibility();
    end;

    local procedure SetFundraisingVisibility()
    begin
        ShowFundraising := Rec."Exhibition Type" = "Exhibition Type"::Charity;
        ShowSponsor := Rec."Exhibition Type" = "Exhibition Type"::CorporateSponsored;
    end;
}
