namespace Nubimancy.Tournament.Match;

using Nubimancy.Tournament.Arena;
using Nubimancy.Exhibition.Event;

table 53021 "Match Record"
{
    Caption = 'Match Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the match record.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event this match belongs to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Event Header"."No.";
        }
        field(3; "Round No."; Integer)
        {
            Caption = 'Round No.';
            ToolTip = 'Specifies the round number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "Match No."; Integer)
        {
            Caption = 'Match No.';
            ToolTip = 'Specifies the match number within the round.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Fighter A Contact No."; Code[20])
        {
            Caption = 'Fighter A Contact No.';
            ToolTip = 'Specifies the contact number of Fighter A.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(11; "Fighter A Name"; Text[100])
        {
            Caption = 'Fighter A Name';
            ToolTip = 'Specifies the name of Fighter A.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Fighter B Contact No."; Code[20])
        {
            Caption = 'Fighter B Contact No.';
            ToolTip = 'Specifies the contact number of Fighter B.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(13; "Fighter B Name"; Text[100])
        {
            Caption = 'Fighter B Name';
            ToolTip = 'Specifies the name of Fighter B.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; "Arena Type"; Enum "Arena Type")
        {
            Caption = 'Arena Type';
            ToolTip = 'Specifies the arena type where the match took place.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "Arena Profile Code"; Code[20])
        {
            Caption = 'Arena Profile Code';
            ToolTip = 'Specifies the specific arena where the match took place.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Arena Profile".Code;
        }
        field(22; "Environmental Severity"; Enum "Environmental Severity")
        {
            Caption = 'Environmental Severity';
            ToolTip = 'Specifies the environmental conditions during the match.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(23; "Environmental Risk %"; Decimal)
        {
            Caption = 'Environmental Risk %';
            ToolTip = 'Specifies the environmental risk percentage at match time.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(30; "Result for Fighter A"; Enum "Match Result")
        {
            Caption = 'Result for Fighter A';
            ToolTip = 'Specifies the match result for Fighter A.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; "Result for Fighter B"; Enum "Match Result")
        {
            Caption = 'Result for Fighter B';
            ToolTip = 'Specifies the match result for Fighter B.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(32; "Winner Contact No."; Code[20])
        {
            Caption = 'Winner Contact No.';
            ToolTip = 'Specifies the contact number of the winner.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(33; "Rounds Won A"; Integer)
        {
            Caption = 'Rounds Won A';
            ToolTip = 'Specifies the number of rounds won by Fighter A.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(34; "Rounds Won B"; Integer)
        {
            Caption = 'Rounds Won B';
            ToolTip = 'Specifies the number of rounds won by Fighter B.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(40; "Judge Score A"; Decimal)
        {
            Caption = 'Judge Score A';
            ToolTip = 'Specifies the judge score for Fighter A with environmental weighting.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(41; "Judge Score B"; Decimal)
        {
            Caption = 'Judge Score B';
            ToolTip = 'Specifies the judge score for Fighter B with environmental weighting.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(50; "Techniques Used A"; Text[250])
        {
            Caption = 'Techniques Used A';
            ToolTip = 'Specifies the techniques used by Fighter A during the match.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(51; "Techniques Used B"; Text[250])
        {
            Caption = 'Techniques Used B';
            ToolTip = 'Specifies the techniques used by Fighter B during the match.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(60; "Match Date"; Date)
        {
            Caption = 'Match Date';
            ToolTip = 'Specifies the date the match took place.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(61; "Match Time"; Time)
        {
            Caption = 'Match Time';
            ToolTip = 'Specifies the time the match started.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(62; "Match Duration (Min)"; Integer)
        {
            Caption = 'Match Duration (Min)';
            ToolTip = 'Specifies the actual match duration in minutes.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(70; "Cultural Review Required"; Boolean)
        {
            Caption = 'Cultural Review Required';
            ToolTip = 'Specifies whether this match is flagged for cultural rule review.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(71; "Cultural Review Notes"; Text[250])
        {
            Caption = 'Cultural Review Notes';
            ToolTip = 'Specifies notes regarding cultural rule compliance for this match.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(80; "Points Awarded A"; Decimal)
        {
            Caption = 'Points Awarded A';
            ToolTip = 'Specifies the qualification points awarded to Fighter A.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(81; "Points Awarded B"; Decimal)
        {
            Caption = 'Points Awarded B';
            ToolTip = 'Specifies the qualification points awarded to Fighter B.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(EventRoundKey; "Event No.", "Round No.", "Match No.")
        {
        }
        key(FighterAKey; "Fighter A Contact No.", "Match Date")
        {
        }
        key(FighterBKey; "Fighter B Contact No.", "Match Date")
        {
        }
        key(WinnerKey; "Winner Contact No.")
        {
        }
    }
}
