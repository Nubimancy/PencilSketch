namespace Nubimancy.Tournament.Exhibition;

page 53053 ExhibitionFundraisingFactBox
{
    Caption = 'Fundraising Summary';
    PageType = CardPart;
    SourceTable = "Exhibition Match";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            field("Fundraising Target"; Rec."Fundraising Target")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the fundraising target amount for this charity match.';
            }
            field("Fundraising Actual"; Rec."Fundraising Actual")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the actual amount raised.';
            }
            field(FundraisingProgress; GetProgressPct())
            {
                Caption = 'Progress %';
                ApplicationArea = All;
                ToolTip = 'Specifies the percentage of the fundraising target achieved.';
                DecimalPlaces = 1;
                StyleExpr = GetProgressStyle();
                Editable = false;
            }
            field(Beneficiary; Rec.Beneficiary)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the beneficiary organisation receiving the funds.';
            }
        }
    }

    local procedure GetProgressPct(): Decimal
    begin
        if Rec."Fundraising Target" = 0 then
            exit(0);
        exit(Round(Rec."Fundraising Actual" / Rec."Fundraising Target" * 100, 0.1));
    end;

    local procedure GetProgressStyle(): Text
    var
        Progress: Decimal;
    begin
        Progress := GetProgressPct();
        if Progress >= 100 then
            exit('Favorable');
        if Progress >= 75 then
            exit('Ambiguous');
        exit('Unfavorable');
    end;
}
