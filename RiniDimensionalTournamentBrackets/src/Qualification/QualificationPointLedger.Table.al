namespace Nubimancy.Tournament.Qualification;

using Nubimancy.Tournament.Arena;

table 53030 "Qualification Point Ledger"
{
    Caption = 'Qualification Point Ledger';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Fighter Contact No."; Code[20])
        {
            Caption = 'Fighter Contact No.';
            ToolTip = 'Specifies the contact number of the fighter.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(3; "Fighter Name"; Text[100])
        {
            Caption = 'Fighter Name';
            ToolTip = 'Specifies the name of the fighter.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "Season Code"; Code[20])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the season this entry belongs to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event that generated these points.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Arena Type"; Enum "Arena Type")
        {
            Caption = 'Arena Type';
            ToolTip = 'Specifies the arena type where points were earned.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Arena Profile Code"; Code[20])
        {
            Caption = 'Arena Profile Code';
            ToolTip = 'Specifies the specific arena where points were earned.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Arena Profile".Code;
        }
        field(13; "Match Record Entry No."; Integer)
        {
            Caption = 'Match Record Entry No.';
            ToolTip = 'Specifies the match record that generated these points.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; "Base Points"; Decimal)
        {
            Caption = 'Base Points';
            ToolTip = 'Specifies the base points before arena weighting.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(21; "Arena Weighting"; Decimal)
        {
            Caption = 'Arena Weighting';
            ToolTip = 'Specifies the arena difficulty weighting applied (Volcanic=1.5, Sea=1.3, Desert=1.2, Underground=1.1, Mountain=1.0).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(22; "Weighted Points"; Decimal)
        {
            Caption = 'Weighted Points';
            ToolTip = 'Specifies the points after arena weighting (Base Points x Arena Weighting).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(30; "Entry Date"; Date)
        {
            Caption = 'Entry Date';
            ToolTip = 'Specifies the date these points were earned.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; "Entry Type"; Option)
        {
            Caption = 'Entry Type';
            ToolTip = 'Specifies the type of point entry.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Match Result","Tournament Placement","Bonus","Wildcard Invitation";
            OptionCaption = ' ,Match Result,Tournament Placement,Bonus,Wildcard Invitation';
        }
        field(40; "Qualification Status"; Enum "Qualification Status")
        {
            Caption = 'Qualification Status';
            ToolTip = 'Specifies the fighter qualification status at time of entry.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(FighterSeasonKey; "Fighter Contact No.", "Season Code")
        {
            SumIndexFields = "Weighted Points";
        }
        key(ArenaKey; "Arena Type", "Fighter Contact No.", "Season Code")
        {
            SumIndexFields = "Weighted Points";
        }
        key(EventKey; "Event No.")
        {
        }
        key(DateKey; "Entry Date")
        {
        }
    }
}
