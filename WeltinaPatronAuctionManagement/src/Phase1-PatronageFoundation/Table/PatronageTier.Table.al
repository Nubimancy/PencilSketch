namespace Nubimancy.PatronAuction.Patronage;

table 57000 "Patronage Tier"
{
    Caption = 'Patronage Tier';
    DataClassification = CustomerContent;
    LookupPageId = "Patronage Tier Setup";
    DrillDownPageId = "Patronage Tier Setup";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for the patronage tier.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; "Description"; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the patronage tier.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Patronage Level"; Enum "Patronage Level")
        {
            Caption = 'Patronage Level';
            ToolTip = 'Specifies the patronage level associated with this tier.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "Minimum Annual Funding"; Decimal)
        {
            Caption = 'Minimum Annual Funding';
            ToolTip = 'Specifies the minimum annual funding required for this tier.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(5; "Benefits Description"; Text[250])
        {
            Caption = 'Benefits Description';
            ToolTip = 'Specifies the benefits included in this patronage tier.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; "Exclusive Tour Access"; Boolean)
        {
            Caption = 'Exclusive Tour Access';
            ToolTip = 'Specifies whether this tier includes access to exclusive tours.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; "Research Briefing Access"; Boolean)
        {
            Caption = 'Research Briefing Access';
            ToolTip = 'Specifies whether this tier includes access to research briefings.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; "Named Program Eligibility"; Boolean)
        {
            Caption = 'Named Program Eligibility';
            ToolTip = 'Specifies whether patrons at this tier can sponsor named conservation programs.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; "Recognition Level"; Text[50])
        {
            Caption = 'Recognition Level';
            ToolTip = 'Specifies the public recognition level for this tier.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Sort Order"; Integer)
        {
            Caption = 'Sort Order';
            ToolTip = 'Specifies the display sort order for this tier.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(SortKey; "Sort Order")
        {
        }
    }
}
