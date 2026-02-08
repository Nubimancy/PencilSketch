namespace Nubimancy.MultiPlanar.Quality;

page 59005 "Cross-Dim. Quality Dashboard"
{
    Caption = 'Cross-Dimensional Quality Dashboard';
    PageType = List;
    SourceTable = "Dimensional Quality Test";
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;
    AboutTitle = 'Monitor dimensional quality testing';
    AboutText = 'Track quality tests for items produced in dimensional work centers. Monitor temporal test results, quality drift percentages, certification stamps, and ensure dimensional stability compliance.';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                    ApplicationArea = All;
                }
                field("Production Order No."; Rec."Production Order No.")
                {
                    Caption = 'Production Order No.';
                    ToolTip = 'Specifies the production order.';
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the item.';
                    ApplicationArea = All;
                }
                field("Dimensional Work Center"; Rec."Dimensional Work Center")
                {
                    Caption = 'Dimensional Work Center';
                    ToolTip = 'Specifies the work center.';
                    ApplicationArea = All;
                }
                field("Test Date"; Rec."Test Date")
                {
                    Caption = 'Test Date';
                    ToolTip = 'Specifies the test date.';
                    ApplicationArea = All;
                }
                field("Test Type"; Rec."Test Type")
                {
                    Caption = 'Test Type';
                    ToolTip = 'Specifies the test type.';
                    ApplicationArea = All;
                }
                field("Test Result"; Rec."Test Result")
                {
                    Caption = 'Test Result';
                    ToolTip = 'Specifies the test result.';
                    ApplicationArea = All;
                }
                field("Quality Drift Percentage"; Rec."Quality Drift Percentage")
                {
                    Caption = 'Quality Drift %';
                    ToolTip = 'Specifies the drift percentage.';
                    ApplicationArea = All;
                }
                field("Passed"; Rec.Passed)
                {
                    Caption = 'Passed';
                    ToolTip = 'Specifies whether the test passed.';
                    ApplicationArea = All;
                }
                field("Quality Grade"; Rec."Quality Grade")
                {
                    Caption = 'Quality Grade';
                    ToolTip = 'Specifies the quality grade.';
                    ApplicationArea = All;
                }
                field("Certification Stamp"; Rec."Certification Stamp")
                {
                    Caption = 'Certification Stamp';
                    ToolTip = 'Specifies the certification stamp.';
                    ApplicationArea = All;
                }
                field("Tested By"; Rec."Tested By")
                {
                    Caption = 'Tested By';
                    ToolTip = 'Specifies who tested.';
                    ApplicationArea = All;
                }
                field("Notes"; Rec.Notes)
                {
                    Caption = 'Notes';
                    ToolTip = 'Specifies test notes.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(GenerateCertification)
            {
                Caption = 'Generate Certification';
                ToolTip = 'Generate a dimensional certification stamp for the selected item.';
                ApplicationArea = All;
                Image = Certificate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    QualityValidator: Codeunit "Dimensional Quality Validator";
                    Stamp: Code[50];
                begin
                    Stamp := QualityValidator.GenerateCertificationStamp(Rec."Production Order No.", Rec."Item No.");
                    if Stamp <> '' then
                        Message(CertGeneratedLbl, Stamp)
                    else
                        Message(CertFailedLbl);
                    CurrPage.Update(false);
                end;
            }
        }
    }

    var
        CertGeneratedLbl: Label 'Certification stamp generated: %1', Comment = '%1 = Stamp';
        CertFailedLbl: Label 'Certification could not be generated. Not all quality tests have passed.';
}
