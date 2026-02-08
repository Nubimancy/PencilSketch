namespace Nubimancy.Tournament.Match;

using Nubimancy.Tournament.Arena;
using Nubimancy.Exhibition.Event;

table 53020 TournamentBracket
{
    Caption = 'Tournament Bracket';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EventNo; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event this bracket belongs to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Event Header"."No.";
        }
        field(2; SlotNo; Integer)
        {
            Caption = 'Slot No.';
            ToolTip = 'Specifies the position slot in the bracket.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; RoundNo; Integer)
        {
            Caption = 'Round No.';
            ToolTip = 'Specifies the round number within the tournament.';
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
        field(5; ParticipantContactNo; Code[20])
        {
            Caption = 'Participant Contact No.';
            ToolTip = 'Specifies the contact number of the fighter in this slot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(6; ParticipantName; Text[100])
        {
            Caption = 'Participant Name';
            ToolTip = 'Specifies the name of the fighter in this slot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; BracketType; Option)
        {
            Caption = 'Bracket Type';
            ToolTip = 'Specifies whether this is a winners or losers bracket slot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Winners","Losers";
            OptionCaption = ' ,Winners,Losers';
        }
        field(11; SeedPosition; Integer)
        {
            Caption = 'Seed Position';
            ToolTip = 'Specifies the seed position of the fighter based on qualification points.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; SlotStatus; Option)
        {
            Caption = 'Slot Status';
            ToolTip = 'Specifies the current status of this bracket slot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ",Pending,"In Progress",Completed,Eliminated,Bye;
            OptionCaption = ' ,Pending,In Progress,Completed,Eliminated,Bye';
        }
        field(13; AdvancedFromSlot; Integer)
        {
            Caption = 'Advanced From Slot';
            ToolTip = 'Specifies the previous bracket slot this fighter advanced from.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(14; NextSlotNo; Integer)
        {
            Caption = 'Next Slot No.';
            ToolTip = 'Specifies the next bracket slot if the fighter wins.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(15; LoserNextSlotNo; Integer)
        {
            Caption = 'Loser Next Slot No.';
            ToolTip = 'Specifies the losers bracket slot if the fighter loses.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; EventNo, SlotNo)
        {
            Clustered = true;
        }
        key(RoundKey; EventNo, RoundNo, MatchNo)
        {
        }
        key(BracketTypeKey; EventNo, BracketType, RoundNo)
        {
        }
        key(ParticipantKey; ParticipantContactNo)
        {
        }
    }
}
