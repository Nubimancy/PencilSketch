namespace Nubimancy.PatronAuction.Patronage;

tableextension 57000 CustomerPatron extends Customer
{
    fields
    {
        field(57000; PTEPatronageTierCode; Code[20])
        {
            Caption = 'Patronage Tier Code';
            ToolTip = 'Specifies the patronage tier for this customer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Patronage Tier".Code;
        }
        field(57001; PTEPatronageLevel; Enum "Patronage Level")
        {
            Caption = 'Patronage Level';
            ToolTip = 'Specifies the current patronage level for this customer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57002; PTETotalFundingAmount; Decimal)
        {
            Caption = 'Total Funding Amount';
            ToolTip = 'Specifies the total lifetime funding amount from this patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57003; PTEConservationPreferences; Text[250])
        {
            Caption = 'Conservation Preferences';
            ToolTip = 'Specifies the patron conservation interests and preferences.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57004; PTERecognitionLevel; Text[50])
        {
            Caption = 'Recognition Level';
            ToolTip = 'Specifies the public recognition level for this patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57005; PTEPatronSince; Date)
        {
            Caption = 'Patron Since';
            ToolTip = 'Specifies the date this customer first became a patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57006; PTENextRenewalDate; Date)
        {
            Caption = 'Next Renewal Date';
            ToolTip = 'Specifies the next patronage renewal date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57007; PTEEngagementScore; Integer)
        {
            Caption = 'Engagement Score';
            ToolTip = 'Specifies the calculated patron engagement score.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57008; PTERetentionRisk; Option)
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
