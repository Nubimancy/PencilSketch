namespace Nubimancy.Tournament.Qualification;

using Nubimancy.Tournament.Arena;

page 53032 "Peak Invitation Management"
{
    Caption = 'Peak Invitation Management';
    PageType = Worksheet;
    AboutTitle = 'Manage Peak Championship Qualifications';
    AboutText = 'Use this worksheet to track fighter qualification standings, issue wildcard invitations, and manage entry slots for The Peak championship tournament.';
    SourceTable = "Qualification Point Ledger";
    ApplicationArea = All;
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            group(SeasonFilter)
            {
                Caption = 'Season Filter';

                field(SeasonCodeFilter; SeasonCodeGlobal)
                {
                    Caption = 'Season Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the season to view qualification standings for.';

                    trigger OnValidate()
                    begin
                        Rec.SetRange("Season Code", SeasonCodeGlobal);
                        CurrPage.Update(false);
                    end;
                }
                field(QualifiedCount; GetQualifiedCount())
                {
                    Caption = 'Qualified Fighters';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of fighters who have qualified for The Peak.';
                    Editable = false;
                }
                field(WildcardSlots; GetWildcardSlots())
                {
                    Caption = 'Wildcard Slots Available';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of wildcard invitation slots remaining.';
                    Editable = false;
                }
                field(PeakCapacity; GetPeakCap())
                {
                    Caption = 'Peak Total Capacity';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total fighter capacity for The Peak championship.';
                    Editable = false;
                }
            }
            repeater(Fighters)
            {
                field("Fighter Contact No."; Rec."Fighter Contact No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fighter.';
                }
                field("Fighter Name"; Rec."Fighter Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fighter name.';
                }
                field("Arena Type"; Rec."Arena Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena type.';
                }
                field("Weighted Points"; Rec."Weighted Points")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies weighted points for this entry.';
                }
                field("Qualification Status"; Rec."Qualification Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the qualification status.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(IssueWildcard)
            {
                Caption = 'Issue Wildcard Invitation';
                ToolTip = 'Issues a wildcard invitation to the selected fighter for The Peak championship.';
                ApplicationArea = All;
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    QualPointLedger: Record "Qualification Point Ledger";
                    WildcardIssuedMsg: Label 'Wildcard invitation issued to %1.', Comment = '%1 = Fighter Name';
                begin
                    QualPointLedger.Init();
                    QualPointLedger."Fighter Contact No." := Rec."Fighter Contact No.";
                    QualPointLedger."Fighter Name" := Rec."Fighter Name";
                    QualPointLedger."Season Code" := Rec."Season Code";
                    QualPointLedger."Entry Type" := QualPointLedger."Entry Type"::"Wildcard Invitation";
                    QualPointLedger."Entry Date" := Today;
                    QualPointLedger."Qualification Status" := "Qualification Status"::Qualified;
                    QualPointLedger.Insert(true);
                    Message(WildcardIssuedMsg, Rec."Fighter Name");
                end;
            }
            action(RecalculateAll)
            {
                Caption = 'Recalculate Standings';
                ToolTip = 'Recalculates all fighter qualification statuses for the selected season.';
                ApplicationArea = All;
                Image = Recalculate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    QualCalc: Codeunit "Qualification Calculator";
                    QualPointLedger: Record "Qualification Point Ledger";
                    LastContactNo: Code[20];
                    StandingsRecalculatedMsg: Label 'Standings recalculated for season %1.', Comment = '%1 = Season Code';
                begin
                    QualPointLedger.SetRange("Season Code", SeasonCodeGlobal);
                    if QualPointLedger.FindSet() then
                        repeat
                            if QualPointLedger."Fighter Contact No." <> LastContactNo then begin
                                LastContactNo := QualPointLedger."Fighter Contact No.";
                                QualPointLedger."Qualification Status" := QualCalc.DetermineQualificationStatus(LastContactNo, SeasonCodeGlobal);
                                QualPointLedger.Modify(true);
                            end;
                        until QualPointLedger.Next() = 0;

                    CurrPage.Update(false);
                    Message(StandingsRecalculatedMsg, SeasonCodeGlobal);
                end;
            }
        }
    }

    var
        SeasonCodeGlobal: Code[20];

    local procedure GetQualifiedCount(): Integer
    var
        QualCalc: Codeunit "Qualification Calculator";
    begin
        exit(QualCalc.GetQualifiedFighterCount(SeasonCodeGlobal));
    end;

    local procedure GetWildcardSlots(): Integer
    var
        QualCalc: Codeunit "Qualification Calculator";
    begin
        exit(QualCalc.GetWildcardSlotsAvailable(SeasonCodeGlobal));
    end;

    local procedure GetPeakCap(): Integer
    var
        QualCalc: Codeunit "Qualification Calculator";
    begin
        exit(QualCalc.GetPeakCapacity());
    end;
}
