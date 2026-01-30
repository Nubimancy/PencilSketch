namespace Nubimancy.PatronAuction.Patronage;

tableextension 57000 "Customer Patron" extends Customer
{
    fields
    {
        field(57000; "Patronage Tier Code"; Code[20])
        {
            Caption = 'Patronage Tier Code';
            ToolTip = 'Specifies the patronage tier for this customer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Patronage Tier".Code;
        }
        field(57001; "Patronage Level"; Enum "Patronage Level")
        {
            Caption = 'Patronage Level';
            ToolTip = 'Specifies the current patronage level for this customer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57002; "Total Funding Amount"; Decimal)
        {
            Caption = 'Total Funding Amount';
            ToolTip = 'Specifies the total lifetime funding amount from this patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57003; "Conservation Preferences"; Text[250])
        {
            Caption = 'Conservation Preferences';
            ToolTip = 'Specifies the patron conservation interests and preferences.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57004; "Recognition Level"; Text[50])
        {
            Caption = 'Recognition Level';
            ToolTip = 'Specifies the public recognition level for this patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57005; "Patron Since"; Date)
        {
            Caption = 'Patron Since';
            ToolTip = 'Specifies the date this customer first became a patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57006; "Next Renewal Date"; Date)
        {
            Caption = 'Next Renewal Date';
            ToolTip = 'Specifies the next patronage renewal date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57007; "Engagement Score"; Integer)
        {
            Caption = 'Engagement Score';
            ToolTip = 'Specifies the calculated patron engagement score.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57008; "Retention Risk"; Option)
        {
            Caption = 'Retention Risk';
            ToolTip = 'Specifies the patron retention risk indicator.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = Low,Medium,High;
            OptionCaption = 'Low,Medium,High';
        }
    }
}
