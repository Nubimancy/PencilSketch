namespace Nubimancy.Tournament.Match;

using Nubimancy.Tournament.Arena;
using Nubimancy.Exhibition.Event;

table 53021 MatchRecord
{
    Caption = 'Match Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the match record.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; EventNo; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event this match belongs to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Event Header"."No.";
        }
        field(3; RoundNo; Integer)
        {
            Caption = 'Round No.';
            ToolTip = 'Specifies the round number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; MatchNo; Integer)
        {
            Caption = 'Match No.';
            ToolTip = 'Specifies the match number within the round.';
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
        field(20; ArenaType; Enum ArenaType)
        {
            Caption = 'Arena Type';
            ToolTip = 'Specifies the arena type where the match took place.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; ArenaProfileCode; Code[20])
        {
            Caption = 'Arena Profile Code';
            ToolTip = 'Specifies the specific arena where the match took place.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = ArenaProfile.Code;
        }
        field(22; EnvironmentalSeverity; Enum EnvironmentalSeverity)
        {
            Caption = 'Environmental Severity';
            ToolTip = 'Specifies the environmental conditions during the match.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(23; EnvironmentalRiskPct; Decimal)
        {
            Caption = 'Environmental Risk %';
            ToolTip = 'Specifies the environmental risk percentage at match time.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(30; ResultforFighterA; Enum MatchResult)
        {
            Caption = 'Result for Fighter A';
            ToolTip = 'Specifies the match result for Fighter A.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; ResultforFighterB; Enum MatchResult)
        {
            Caption = 'Result for Fighter B';
            ToolTip = 'Specifies the match result for Fighter B.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(32; WinnerContactNo; Code[20])
        {
            Caption = 'Winner Contact No.';
            ToolTip = 'Specifies the contact number of the winner.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(33; RoundsWonA; Integer)
        {
            Caption = 'Rounds Won A';
            ToolTip = 'Specifies the number of rounds won by Fighter A.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(34; RoundsWonB; Integer)
        {
            Caption = 'Rounds Won B';
            ToolTip = 'Specifies the number of rounds won by Fighter B.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(40; JudgeScoreA; Decimal)
        {
            Caption = 'Judge Score A';
            ToolTip = 'Specifies the judge score for Fighter A with environmental weighting.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(41; JudgeScoreB; Decimal)
        {
            Caption = 'Judge Score B';
            ToolTip = 'Specifies the judge score for Fighter B with environmental weighting.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(50; TechniquesUsedA; Text[250])
        {
            Caption = 'Techniques Used A';
            ToolTip = 'Specifies the techniques used by Fighter A during the match.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(51; TechniquesUsedB; Text[250])
        {
            Caption = 'Techniques Used B';
            ToolTip = 'Specifies the techniques used by Fighter B during the match.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(60; MatchDate; Date)
        {
            Caption = 'Match Date';
            ToolTip = 'Specifies the date the match took place.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(61; MatchTime; Time)
        {
            Caption = 'Match Time';
            ToolTip = 'Specifies the time the match started.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(62; MatchDurationMin; Integer)
        {
            Caption = 'Match Duration (Min)';
            ToolTip = 'Specifies the actual match duration in minutes.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(70; CulturalReviewRequired; Boolean)
        {
            Caption = 'Cultural Review Required';
            ToolTip = 'Specifies whether this match is flagged for cultural rule review.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(71; CulturalReviewNotes; Text[250])
        {
            Caption = 'Cultural Review Notes';
            ToolTip = 'Specifies notes regarding cultural rule compliance for this match.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(80; PointsAwardedA; Decimal)
        {
            Caption = 'Points Awarded A';
            ToolTip = 'Specifies the qualification points awarded to Fighter A.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(81; PointsAwardedB; Decimal)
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
        key(PK; EntryNo)
        {
            Clustered = true;
        }
        key(EventRoundKey; EventNo, RoundNo, MatchNo)
        {
        }
        key(FighterAKey; FighterAContactNo, MatchDate)
        {
        }
        key(FighterBKey; FighterBContactNo, MatchDate)
        {
        }
        key(WinnerKey; WinnerContactNo)
        {
        }
    }
}
