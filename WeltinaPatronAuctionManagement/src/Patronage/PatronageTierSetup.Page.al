namespace Nubimancy.PatronAuction.Patronage;

page 57000 "Patronage Tier Setup"
{
    Caption = 'Patronage Tier Setup';
    PageType = List;
    AboutTitle = 'About Patronage Tiers';
    AboutText = 'Configure patronage levels with funding thresholds, benefits descriptions, and recognition levels. Define tier privileges including exclusive tour access, research briefings, and named program eligibility to incentivize conservation support.';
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
                }
                field("Minimum Annual Funding"; Rec."Minimum Annual Funding")
                {
                    ApplicationArea = All;
                }
                field("Benefits Description"; Rec."Benefits Description")
                {
                    ApplicationArea = All;
                }
                field("Exclusive Tour Access"; Rec."Exclusive Tour Access")
                {
                    ApplicationArea = All;
                }
                field("Research Briefing Access"; Rec."Research Briefing Access")
                {
                    ApplicationArea = All;
                }
                field("Named Program Eligibility"; Rec."Named Program Eligibility")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether patrons at this tier can sponsor named programs.';
                }
                field("Recognition Level"; Rec."Recognition Level")
                {
                    ApplicationArea = All;
                }
                field("Sort Order"; Rec."Sort Order")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
