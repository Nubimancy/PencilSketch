namespace Nubimancy.MultiHabitat.Survey;

using Nubimancy.MultiHabitat.Warden;

/// <summary>
/// Card page for managing a single ecological survey record. Displays the survey header,
/// status workflow actions, and a findings subpage linked to the survey. A WardenTerritory
/// FactBox provides geographic and risk context for the surveyed area.
/// </summary>
page 58020 "Ecological Survey Card"
{
    Caption = 'Ecological Survey';
    PageType = Document;
    SourceTable = "Ecological Survey";
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(SurveyNo; Rec.SurveyNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique survey number.';
                }
                field(TerritoryCode; Rec.TerritoryCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the Warden territory being surveyed.';
                }
                field(SurveyDate; Rec.SurveyDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date of the field survey.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    StyleExpr = StatusStyle;
                    ToolTip = 'Specifies the current workflow status of this survey.';
                }
                field(CompletedDate; Rec.CompletedDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    Editable = Rec.Status = Rec.Status::Finalised;
                    ToolTip = 'Specifies the date the survey was finalised.';
                }
                field(ClientNo; Rec.ClientNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the client for this survey, if applicable.';
                }
            }
            group(Surveyor)
            {
                Caption = 'Surveyor';
                field(SurveyorWardenNo; Rec.SurveyorWardenNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the guild member code of the lead surveyor.';
                }
                field(SurveyorWardenName; Rec.SurveyorWardenName)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the surveyor warden name.';
                }
                field(Methodology; Rec.Methodology)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the ecological survey methodology applied.';
                }
            }
            group(Summary)
            {
                Caption = 'Findings Summary';
                field(NoofFindings; Rec."No. of Findings")
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the number of structured finding entries.';
                }
                field(FindingsSummary; Rec.FindingsSummary)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    MultiLine = true;
                    ToolTip = 'Specifies a high-level summary of the survey findings.';
                }
            }
            part(Findings; "Survey Finding Subpage")
            {
                ApplicationArea = 'Nubimancy-Conservation';
                SubPageLink = "Survey No." = field(SurveyNo.);
                Caption = 'Findings';
            }
        }
        area(FactBoxes)
        {
            part(TerritoryInfo; "Warden Territory FactBox")
            {
                ApplicationArea = 'Nubimancy-Conservation';
                SubPageLink = "Code" = field(TerritoryCode);
                Caption = 'Warden Territory';
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(GoInField)
            {
                Caption = 'Go In Field';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Start;
                ToolTip = 'Mark this survey as In Field, indicating the warden team has commenced fieldwork.';
                Enabled = Rec.Status = Rec.Status::Planned;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::InField;
                    Rec.Modify(true);
                end;
            }
            action(StartDataCapture)
            {
                Caption = 'Start Data Capture';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = CreateDocument;
                ToolTip = 'Move the survey to Data Capture status for entering structured findings.';
                Enabled = Rec.Status = Rec.Status::InField;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::DataCapture;
                    Rec.Modify(true);
                end;
            }
            action(DraftReport)
            {
                Caption = 'Create Draft Report';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Draft;
                ToolTip = 'Move the survey to Draft Report status once all findings have been entered.';
                Enabled = Rec.Status = Rec.Status::DataCapture;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::DraftReport;
                    Rec.Modify(true);
                end;
            }
            action(FinaliseReport)
            {
                Caption = 'Finalise Report';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Completed;
                ToolTip = 'Mark the survey report as finalised and ready for delivery.';
                Enabled = Rec.Status = Rec.Status::DraftReport;

                trigger OnAction()
                begin
                    Rec.CompletedDate := Today();
                    Rec.Status := Rec.Status::Finalised;
                    Rec.Modify(true);
                end;
            }
        }
    }

    var
        StatusStyle: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Planned:
                StatusStyle := 'Ambiguous';
            Rec.Status::InField:
                StatusStyle := 'Favorable';
            Rec.Status::DataCapture:
                StatusStyle := 'Favorable';
            Rec.Status::DraftReport:
                StatusStyle := 'Attention';
            Rec.Status::Finalised:
                StatusStyle := 'Favorable';
        end;
    end;
}
