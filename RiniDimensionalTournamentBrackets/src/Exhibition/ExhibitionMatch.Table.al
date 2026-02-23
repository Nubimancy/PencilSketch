namespace Nubimancy.Tournament.Exhibition;

using Nubimancy.Tournament.Arena;
using Nubimancy.Exhibition.Event;

table 53050 ExhibitionMatch
{
    Caption = 'Exhibition Match';
    DataClassification = CustomerContent;
    LookupPageId = "Exhibition Match List";
    DrillDownPageId = "Exhibition Match Card";

    fields
    {
        field(1; ExhibitionNo; Code[20])
        {
            Caption = 'Exhibition No.';
            ToolTip = 'Specifies the unique code identifying this exhibition match.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; ExhibitionType; Enum ExhibitionType)
        {
            Caption = 'Exhibition Type';
            ToolTip = 'Specifies the type of exhibition match (Cross-Arena Champion, Cultural Festival, Charity, Corporate Sponsored).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; ArenaCode; Code[20])
        {
            Caption = 'Arena Code';
            ToolTip = 'Specifies the arena where the exhibition match takes place.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = ArenaProfile.Code;
        }
        field(4; EventDate; Date)
        {
            Caption = 'Event Date';
            ToolTip = 'Specifies the date of the exhibition match.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; FighterAContactNo; Code[20])
        {
            Caption = 'Fighter A Contact No.';
            ToolTip = 'Specifies the contact number of Fighter A.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(11; FighterAName; Text[100])
        {
            Caption = 'Fighter A Name';
            ToolTip = 'Specifies the name of Fighter A.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; FighterBContactNo; Code[20])
        {
            Caption = 'Fighter B Contact No.';
            ToolTip = 'Specifies the contact number of Fighter B.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(13; FighterBName; Text[100])
        {
            Caption = 'Fighter B Name';
            ToolTip = 'Specifies the name of Fighter B.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; Status; Enum ExhibitionStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the exhibition match.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; FundraisingTarget; Decimal)
        {
            Caption = 'Fundraising Target';
            ToolTip = 'Specifies the target fundraising amount for charity exhibition matches.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
            MinValue = 0;
        }
        field(31; FundraisingActual; Decimal)
        {
            Caption = 'Fundraising Actual';
            ToolTip = 'Specifies the actual amount raised from the exhibition match.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
            MinValue = 0;
        }
        field(32; Beneficiary; Text[100])
        {
            Caption = 'Beneficiary';
            ToolTip = 'Specifies the charity or organisation that benefits from fundraising proceeds.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(40; LinkedEventNo; Code[20])
        {
            Caption = 'Linked Event No.';
            ToolTip = 'Specifies the Nimbus Exhibition event associated with this exhibition match, if any.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Event Header"."No.";
        }
        field(41; SponsorName; Text[100])
        {
            Caption = 'Sponsor Name';
            ToolTip = 'Specifies the corporate sponsor name for Corporate Sponsored exhibition matches.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(42; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies additional details or notes about the exhibition match.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; ExhibitionNo)
        {
            Clustered = true;
        }
        key(ArenaDateKey; ArenaCode, EventDate)
        {
        }
        key(ExhibitionTypeKey; ExhibitionType)
        {
        }
        key(StatusKey; Status)
        {
        }
        key(FighterAKey; FighterAContactNo)
        {
        }
        key(FighterBKey; FighterBContactNo)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ExhibitionNo, ExhibitionType, ArenaCode, EventDate)
        {
        }
        fieldgroup(Brick; ExhibitionNo, ExhibitionType, FighterAName, FighterBName, Status)
        {
        }
    }
}
