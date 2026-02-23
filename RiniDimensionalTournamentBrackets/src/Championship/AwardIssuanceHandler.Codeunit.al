namespace Nubimancy.Tournament.Championship;

using Nubimancy.Tournament.Match;
using Nubimancy.Exhibition.Event;

/// <summary>
/// Handles the creation and presentation of championship awards when a tournament closes.
/// Triggered on tournament completion to create ChampionshipAward records for the winner
/// based on the tournament's award configuration.
/// </summary>
codeunit 53051 AwardIssuanceHandler
{
    Caption = 'Award Issuance Handler';

    var
        NoWinnerFoundErr: Label 'No winner found for tournament %1. Awards cannot be issued without a confirmed winner.', Comment = '%1 = Tournament No.';
        AwardAlreadyIssuedErr: Label 'Awards have already been issued for tournament %1.', Comment = '%1 = Tournament No.';
        AwardIssuedMsg: Label 'Championship awards issued for tournament %1. Fighter: %2.', Comment = '%1 = Tournament No., %2 = Fighter Name';

    /// <summary>
    /// Issues championship awards for the winner of the specified tournament.
    /// Creates one ChampionshipAward record per award type configured in the tournament setup.
    /// </summary>
    procedure IssueAwardsForTournament(TournamentNo: Code[20])
    var
        EventHeader: Record "Event Header";
        WinnerContactNo: Code[20];
        WinnerName: Text[100];
    begin
        EventHeader.Get(TournamentNo);

        if AwardsAlreadyIssued(TournamentNo) then begin
            Error(AwardAlreadyIssuedErr, TournamentNo);
        end;

        FindTournamentWinner(TournamentNo, WinnerContactNo, WinnerName);

        if WinnerContactNo = '' then
            Error(NoWinnerFoundErr, TournamentNo);

        CreateAwards(TournamentNo, WinnerContactNo, WinnerName, EventHeader."Starting Date");
        Message(AwardIssuedMsg, TournamentNo, WinnerName);
    end;

    /// <summary>
    /// Records a belt championship award for the tournament winner.
    /// </summary>
    procedure IssueBeltAward(TournamentNo: Code[20]; FighterContactNo: Code[20]; FighterName: Text[100]; PresentationDate: Date)
    begin
        CreateSingleAward(TournamentNo, FighterContactNo, FighterName, "Championship Award Type"::Belt, 0, '', PresentationDate);
    end;

    /// <summary>
    /// Records a prize purse award for the tournament winner.
    /// </summary>
    procedure IssuePurseAward(TournamentNo: Code[20]; FighterContactNo: Code[20]; FighterName: Text[100]; PurseAmount: Decimal; CurrencyCode: Code[10]; PresentationDate: Date)
    begin
        CreateSingleAward(TournamentNo, FighterContactNo, FighterName, "Championship Award Type"::Purse, PurseAmount, CurrencyCode, PresentationDate);
    end;

    /// <summary>
    /// Marks a championship award as formally presented to the fighter.
    /// </summary>
    procedure MarkAsPresented(var ChampionshipAward: Record "Championship Award")
    var
        AlreadyPresentedErr: Label 'Award %1 has already been presented.', Comment = '%1 = Award No.';
    begin
        if ChampionshipAward.Presented then
            Error(AlreadyPresentedErr, ChampionshipAward."Award No.");

        ChampionshipAward.Presented := true;
        ChampionshipAward."Presentation Date" := Today;
        ChampionshipAward.Modify(true);
    end;

    local procedure CreateAwards(TournamentNo: Code[20]; FighterContactNo: Code[20]; FighterName: Text[100]; EventDate: Date)
    begin
        // Issue the standard championship belt
        CreateSingleAward(TournamentNo, FighterContactNo, FighterName, "Championship Award Type"::Belt, 0, '', EventDate);

        // Issue the championship trophy
        CreateSingleAward(TournamentNo, FighterContactNo, FighterName, "Championship Award Type"::Trophy, 0, '', EventDate);
    end;

    local procedure CreateSingleAward(TournamentNo: Code[20]; FighterContactNo: Code[20]; FighterName: Text[100]; AwardType: Enum "Championship Award Type"; PurseAmount: Decimal; CurrencyCode: Code[10]; PresentationDate: Date)
    var
        ChampionshipAward: Record "Championship Award";
        NoSeriesMgt: Codeunit "No. Series";
        AwardNo: Code[20];
    begin
        AwardNo := GenerateAwardNo(TournamentNo, AwardType);

        ChampionshipAward.Init();
        ChampionshipAward."Award No." := AwardNo;
        ChampionshipAward."Tournament No." := TournamentNo;
        ChampionshipAward."Fighter Contact No." := FighterContactNo;
        ChampionshipAward."Fighter Name" := FighterName;
        ChampionshipAward."Award Type" := AwardType;
        ChampionshipAward."Purse Amount" := PurseAmount;
        ChampionshipAward."Currency Code" := CurrencyCode;
        ChampionshipAward."Presentation Date" := PresentationDate;
        ChampionshipAward.Presented := false;
        ChampionshipAward.Insert(true);
    end;

    local procedure FindTournamentWinner(TournamentNo: Code[20]; var WinnerContactNo: Code[20]; var WinnerName: Text[100])
    var
        MatchRecord: Record "Match Record";
    begin
        WinnerContactNo := '';
        WinnerName := '';

        // Find the final match (highest round) for this tournament and extract winner
        MatchRecord.SetRange("Event No.", TournamentNo);
        MatchRecord.SetCurrentKey("Event No.", "Round No.", "Match No.");
        if MatchRecord.FindLast() then begin
            WinnerContactNo := MatchRecord."Winner Contact No.";
            if WinnerContactNo = MatchRecord."Fighter A Contact No." then
                WinnerName := MatchRecord."Fighter A Name"
            else
                WinnerName := MatchRecord."Fighter B Name";
        end;
    end;

    local procedure AwardsAlreadyIssued(TournamentNo: Code[20]): Boolean
    var
        ChampionshipAward: Record "Championship Award";
    begin
        ChampionshipAward.SetRange("Tournament No.", TournamentNo);
        exit(not ChampionshipAward.IsEmpty());
    end;

    local procedure GenerateAwardNo(TournamentNo: Code[20]; AwardType: Enum "Championship Award Type"): Code[20]
    var
        TypeSuffix: Text[10];
    begin
        case AwardType of
            "Championship Award Type"::Belt:
                TypeSuffix := 'BLT';
            "Championship Award Type"::Purse:
                TypeSuffix := 'PRS';
            "Championship Award Type"::Trophy:
                TypeSuffix := 'TRP';
            "Championship Award Type"::HonoraryTitle:
                TypeSuffix := 'HON';
            else
                TypeSuffix := 'AWD';
        end;
        exit(CopyStr(TournamentNo + '-' + TypeSuffix, 1, 20));
    end;
}
