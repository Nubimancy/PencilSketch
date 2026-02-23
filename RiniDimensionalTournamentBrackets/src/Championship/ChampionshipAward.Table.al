namespace Nubimancy.Tournament.Championship;

using Nubimancy.Exhibition.Event;

table 53051 ChampionshipAward
{
    Caption = 'Championship Award';
    DataClassification = CustomerContent;
    LookupPageId = "Championship Award List";
    DrillDownPageId = "Championship Award List";

    fields
    {
        field(1; AwardNo; Code[20])
        {
            Caption = 'Award No.';
            ToolTip = 'Specifies the unique number identifying this championship award.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; TournamentNo; Code[20])
        {
            Caption = 'Tournament No.';
            ToolTip = 'Specifies the tournament event this award belongs to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Event Header"."No.";
        }
        field(3; FighterContactNo; Code[20])
        {
            Caption = 'Fighter Contact No.';
            ToolTip = 'Specifies the contact number of the award recipient.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(4; FighterName; Text[100])
        {
            Caption = 'Fighter Name';
            ToolTip = 'Specifies the name of the award recipient.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; AwardType; Enum ChampionshipAwardType)
        {
            Caption = 'Award Type';
            ToolTip = 'Specifies the type of championship award (Belt, Purse, Trophy, Honorary Title).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; PurseAmount; Decimal)
        {
            Caption = 'Purse Amount';
            ToolTip = 'Specifies the prize purse amount for monetary awards.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
            MinValue = 0;
        }
        field(21; CurrencyCode; Code[10])
        {
            Caption = 'Currency Code';
            ToolTip = 'Specifies the currency for the prize purse amount.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Currency.Code;
        }
        field(30; PresentationDate; Date)
        {
            Caption = 'Presentation Date';
            ToolTip = 'Specifies the date the award was or will be presented to the fighter.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; Presented; Boolean)
        {
            Caption = 'Presented';
            ToolTip = 'Specifies whether the award has been formally presented to the fighter.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(40; AwardDescription; Text[250])
        {
            Caption = 'Award Description';
            ToolTip = 'Specifies additional details about the award, such as title name or belt designation.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; AwardNo)
        {
            Clustered = true;
        }
        key(TournamentKey; TournamentNo)
        {
        }
        key(FighterKey; FighterContactNo, PresentationDate)
        {
        }
        key(AwardTypeKey; AwardType)
        {
        }
        key(PresentedKey; Presented, PresentationDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; AwardNo, TournamentNo, FighterName, AwardType)
        {
        }
        fieldgroup(Brick; AwardNo, FighterName, AwardType, PurseAmount, Presented)
        {
        }
    }
}
