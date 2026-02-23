namespace Nubimancy.Tournament.Exhibition;

using Nubimancy.Tournament.Arena;

page 53050 ExhibitionMatchList
{
    Caption = 'Exhibition Matches';
    PageType = List;
    AboutTitle = 'Browse Exhibition Matches';
    AboutText = 'View and manage exhibition matches across all arena types. Filter by exhibition type to see charity events, cultural festivals, cross-arena champion bouts, or corporate-sponsored matches.';
    SourceTable = "Exhibition Match";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Exhibition Match Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Matches)
            {
                field("Exhibition No."; Rec."Exhibition No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the exhibition match number.';
                }
                field("Exhibition Type"; Rec."Exhibition Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of exhibition match.';
                }
                field("Arena Code"; Rec."Arena Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena.';
                }
                field("Event Date"; Rec."Event Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the exhibition match.';
                }
                field("Fighter A Name"; Rec."Fighter A Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Fighter A.';
                }
                field("Fighter B Name"; Rec."Fighter B Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Fighter B.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the match status.';
                    StyleExpr = GetStatusStyle();
                }
                field("Fundraising Target"; Rec."Fundraising Target")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fundraising target for charity matches.';
                    Visible = false;
                }
                field("Fundraising Actual"; Rec."Fundraising Actual")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual amount raised.';
                    Visible = false;
                }
                field(Beneficiary; Rec.Beneficiary)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the charity beneficiary.';
                    Visible = false;
                }
                field("Sponsor Name"; Rec."Sponsor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the corporate sponsor.';
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(ExhibitionFundraisingFactBox; "Exhibition Fundraising FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Exhibition No." = field("Exhibition No.");
                Visible = IsCharityExhibition;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(NewExhibitionMatch)
            {
                Caption = 'New Exhibition Match';
                ToolTip = 'Create a new exhibition match record.';
                ApplicationArea = All;
                Image = New;
                Promoted = true;
                PromotedCategory = New;
                RunObject = page "Exhibition Match Card";
                RunPageMode = Create;
            }
        }
        area(Navigation)
        {
            action(FilterCharity)
            {
                Caption = 'Charity Matches';
                ToolTip = 'Filter the list to show only charity exhibition matches.';
                ApplicationArea = All;
                Image = Filter;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    Rec.SetRange("Exhibition Type", "Exhibition Type"::Charity);
                    CurrPage.Update(false);
                end;
            }
            action(FilterCorporate)
            {
                Caption = 'Corporate Sponsored';
                ToolTip = 'Filter the list to show only corporate-sponsored exhibition matches.';
                ApplicationArea = All;
                Image = Filter;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    Rec.SetRange("Exhibition Type", "Exhibition Type"::CorporateSponsored);
                    CurrPage.Update(false);
                end;
            }
            action(ClearFilters)
            {
                Caption = 'Clear Filters';
                ToolTip = 'Remove all filters and show all exhibition matches.';
                ApplicationArea = All;
                Image = ClearFilter;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    Rec.SetRange("Exhibition Type");
                    CurrPage.Update(false);
                end;
            }
        }
    }

    var
        IsCharityExhibition: Boolean;

    trigger OnAfterGetRecord()
    begin
        IsCharityExhibition := Rec."Exhibition Type" = "Exhibition Type"::Charity;
    end;

    local procedure GetStatusStyle(): Text
    begin
        case Rec.Status of
            "Exhibition Status"::Draft:
                exit('Standard');
            "Exhibition Status"::Confirmed:
                exit('Favorable');
            "Exhibition Status"::InProgress:
                exit('Ambiguous');
            "Exhibition Status"::Completed:
                exit('Favorable');
            "Exhibition Status"::Cancelled:
                exit('Unfavorable');
            else
                exit('Standard');
        end;
    end;
}
