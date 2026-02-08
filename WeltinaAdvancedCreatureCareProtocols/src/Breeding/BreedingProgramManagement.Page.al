namespace Nubimancy.CreatureCare.Breeding;

using Nubimancy.CreatureCare.Species;

page 56007 "Breeding Program Management"
{
    ApplicationArea = All;
    Caption = 'Breeding Program Management';
    PageType = List;
    AboutTitle = 'About Breeding Programs';
    AboutText = 'Manage breeding records for conservation efforts, including pairing validation, genetic diversity tracking, medical clearances, and hatch date calculations. Ensures responsible breeding practices aligned with species conservation priorities.';
    SourceTable = "Breeding Record";
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number.';
                }
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the species involved.';
                }
                field("Parent A Resource No."; Rec."Parent A Resource No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the first parent creature.';
                }
                field("Parent B Resource No."; Rec."Parent B Resource No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the second parent creature.';
                }
                field("Mating Date"; Rec."Mating Date")
                {
                    ApplicationArea = All;
                }
                field("Expected Hatch Date"; Rec."Expected Hatch Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected hatch or birth date.';
                }
                field("Actual Hatch Date"; Rec."Actual Hatch Date")
                {
                    ApplicationArea = All;
                }
                field("Genetic Diversity Score"; Rec."Genetic Diversity Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the genetic diversity score for this pairing.';
                }
                field("Breeding Status"; Rec."Breeding Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current breeding status.';
                }
                field("Offspring Count"; Rec."Offspring Count")
                {
                    ApplicationArea = All;
                }
                field("Medical Clearance A"; Rec."Medical Clearance A")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether Parent A has medical clearance.';
                }
                field("Medical Clearance B"; Rec."Medical Clearance B")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether Parent B has medical clearance.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ValidatePairing)
            {
                ApplicationArea = All;
                Caption = 'Validate Pairing';
                ToolTip = 'Validates the breeding compatibility of the selected pairing.';
                Image = CheckList;

                trigger OnAction()
                var
                    BreedingCalc: Codeunit "Breeding Compat. Calculator";
                    BreedingPairValidatedMsg: Label 'Breeding pair validated successfully. Genetic diversity and medical clearances confirmed.';
                begin
                    if BreedingCalc.ValidateBreedingPair(Rec."Parent A Resource No.", Rec."Parent B Resource No.", Rec."Species Code") then
                        Message(BreedingPairValidatedMsg);
                end;
            }
            action(CalculateHatchDate)
            {
                ApplicationArea = All;
                Caption = 'Calculate Hatch Date';
                ToolTip = 'Calculates the expected hatch date based on species gestation period.';
                Image = CalculateCalendar;

                trigger OnAction()
                var
                    BreedingCalc: Codeunit "Breeding Compat. Calculator";
                    ErrInfo: ErrorInfo;
                    HatchDateCalculatedMsg: Label 'Expected hatch date calculated: %1', Comment = '%1 = Expected Hatch Date';
                    MatingDateRequiredErr: Label 'Please enter a mating date first.';
                    EnterMatingDateLbl: Label 'Enter Mating Date';
                begin
                    if Rec."Mating Date" <> 0D then begin
                        Rec."Expected Hatch Date" := BreedingCalc.CalculateExpectedHatchDate(Rec."Species Code", Rec."Mating Date");
                        Rec.Modify(true);
                        Message(HatchDateCalculatedMsg, Rec."Expected Hatch Date");
                    end else begin
                        ErrInfo.Title := 'Mating Date Required';
                        ErrInfo.Message := MatingDateRequiredErr;
                        ErrInfo.DetailedMessage := 'The expected hatch date calculation requires a mating date. Enter the date when breeding occurred.';
                        ErrInfo.PageNo := Page::"Breeding Program Management";
                        ErrInfo.RecordId := Rec.RecordId;
                        ErrInfo.FieldNo := Rec.FieldNo("Mating Date");
                        Error(ErrInfo);
                    end;
                end;
            }
        }
    }
}
