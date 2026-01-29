namespace Nubimancy.Tournament.Qualification;

using Nubimancy.Tournament.Arena;

page 53031 "Qualification Summary FactBox"
{
    Caption = 'Qualification Summary';
    PageType = CardPart;
    SourceTable = "Qualification Point Ledger";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            field("Fighter Contact No."; Rec."Fighter Contact No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the fighter.';
            }
            field(TotalPoints; GetTotalPoints())
            {
                Caption = 'Total Weighted Points';
                ApplicationArea = All;
                ToolTip = 'Specifies the total weighted points for this fighter in this season.';
            }
            field(QualificationThreshold; GetThreshold())
            {
                Caption = 'Qualification Threshold';
                ApplicationArea = All;
                ToolTip = 'Specifies the points needed to qualify for The Peak.';
            }
            field(PointsNeeded; GetPointsNeeded())
            {
                Caption = 'Points Needed';
                ApplicationArea = All;
                ToolTip = 'Specifies additional points needed to qualify.';
            }
            field(CurrentStatus; GetCurrentStatus())
            {
                Caption = 'Current Status';
                ApplicationArea = All;
                ToolTip = 'Specifies the current qualification status.';
            }
        }
    }

    local procedure GetTotalPoints(): Decimal
    var
        QualCalc: Codeunit "Qualification Calculator";
    begin
        exit(QualCalc.CalculateTotalPoints(Rec."Fighter Contact No.", Rec."Season Code"));
    end;

    local procedure GetThreshold(): Decimal
    var
        QualCalc: Codeunit "Qualification Calculator";
    begin
        exit(QualCalc.GetQualificationThreshold());
    end;

    local procedure GetPointsNeeded(): Decimal
    var
        QualCalc: Codeunit "Qualification Calculator";
    begin
        exit(QualCalc.GetPointsNeededForQualification(Rec."Fighter Contact No.", Rec."Season Code"));
    end;

    local procedure GetCurrentStatus(): Text
    var
        QualCalc: Codeunit "Qualification Calculator";
        Status: Enum "Qualification Status";
    begin
        Status := QualCalc.DetermineQualificationStatus(Rec."Fighter Contact No.", Rec."Season Code");
        exit(Format(Status));
    end;
}
