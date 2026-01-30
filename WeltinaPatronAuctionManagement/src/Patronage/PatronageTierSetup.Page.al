namespace Nubimancy.PatronAuction.Patronage;

page 57000 "Patronage Tier Setup"
{
    Caption = 'Patronage Tier Setup';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Patronage Tier";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for the patronage tier.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the patronage tier.';
                }
                field("Patronage Level"; Rec."Patronage Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patronage level associated with this tier.';
                }
                field("Minimum Annual Funding"; Rec."Minimum Annual Funding")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum annual funding required for this tier.';
                }
                field("Benefits Description"; Rec."Benefits Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the benefits included in this patronage tier.';
                }
                field("Exclusive Tour Access"; Rec."Exclusive Tour Access")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this tier includes access to exclusive tours.';
                }
                field("Research Briefing Access"; Rec."Research Briefing Access")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this tier includes access to research briefings.';
                }
                field("Named Program Eligibility"; Rec."Named Program Eligibility")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether patrons at this tier can sponsor named programs.';
                }
                field("Recognition Level"; Rec."Recognition Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the public recognition level for this tier.';
                }
                field("Sort Order"; Rec."Sort Order")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the display sort order for this tier.';
                }
            }
        }
    }
}
