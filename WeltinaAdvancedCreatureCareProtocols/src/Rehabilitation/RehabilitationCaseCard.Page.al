namespace Nubimancy.CreatureCare.Rehabilitation;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;

page 56011 RehabilitationCaseCard
{
    ApplicationArea = 'Nubimancy-Conservation';
    Caption = 'Rehabilitation Case';
    PageType = Card;
    AboutTitle = 'About Rehabilitation Cases';
    AboutText = 'Manage the full rehabilitation lifecycle for a creature from intake through to discharge or release. Track the rehab stage, assigned warden, goals, and record discharge assessments to document outcomes.';
    SourceTable = "Rehabilitation Case";
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(CaseNo.; Rec.CaseNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique rehabilitation case number.';
                }
                field(CreatureNo.; Rec.CreatureNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the creature assigned to this rehabilitation case.';
                }
                field(SpeciesCode; Rec.SpeciesCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the species of the creature.';
                }
                field(AssignedWarden; Rec.AssignedWarden)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the warden responsible for this case.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the overall case status.';
                }
            }
            group(RehabPlan)
            {
                Caption = 'Rehabilitation Plan';

                field(RehabStage; Rec.RehabStage)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the current rehabilitation stage.';
                }
                field(RehabGoal; Rec.RehabGoal)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    MultiLine = true;
                    ToolTip = 'Specifies the rehabilitation goal for this creature.';
                }
                field(StartDate; Rec.StartDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date this case was opened.';
                }
                field(TargetReleaseDate; Rec.TargetReleaseDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the target discharge or release date.';
                }
            }
            group(Admission)
            {
                Caption = 'Admission';

                field(AdmissionNotes; Rec.AdmissionNotes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    MultiLine = true;
                    ToolTip = 'Specifies intake notes describing the creature''s condition on arrival.';
                }
            }
            part(DischargeAssessmentsSubpage; DischargeAssessments)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                Caption = 'Discharge Assessments';
                SubPageLink = CaseNo. = field(CaseNo.);
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = 'Nubimancy-Conservation';
            }
            systempart(Links; Links)
            {
                ApplicationArea = 'Nubimancy-Conservation';
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(AdvanceStage)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                Caption = 'Advance Stage';
                Image = NextRecord;
                ToolTip = 'Advances this rehabilitation case to the next stage in the workflow.';

                trigger OnAction()
                var
                    StageAdvancedMsg: Label 'Rehabilitation case %1 advanced to stage: %2.', Comment = '%1 = Case No., %2 = Stage';
                    AlreadyClosedMsg: Label 'This rehabilitation case is already at the Closed stage.';
                begin
                    case Rec.RehabStage of
                        Rec.RehabStage::Intake:
                            Rec.RehabStage := Rec.RehabStage::Stabilisation;
                        Rec.RehabStage::Stabilisation:
                            Rec.RehabStage := Rec.RehabStage::ActiveRehabilitation;
                        Rec.RehabStage::ActiveRehabilitation:
                            Rec.RehabStage := Rec.RehabStage::PreRelease;
                        Rec.RehabStage::PreRelease:
                            Rec.RehabStage := Rec.RehabStage::Closed;
                        Rec.RehabStage::Closed:
                            begin
                                Message(AlreadyClosedMsg);
                                exit;
                            end;
                    end;
                    Rec.Modify(true);
                    Message(StageAdvancedMsg, Rec.CaseNo., Rec.RehabStage);
                end;
            }
            action(Discharge)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                Caption = 'Discharge';
                Image = PostDocument;
                ToolTip = 'Marks this rehabilitation case as Discharged and closes the workflow.';

                trigger OnAction()
                var
                    DischargedMsg: Label 'Rehabilitation case %1 has been discharged.', Comment = '%1 = Case No.';
                    NotPreReleaseMsg: Label 'The case must be at the Pre-Release stage before discharging.';
                begin
                    if Rec.RehabStage <> Rec.RehabStage::PreRelease then begin
                        Message(NotPreReleaseMsg);
                        exit;
                    end;
                    Rec.Status := Rec.Status::Discharged;
                    Rec.RehabStage := Rec.RehabStage::Closed;
                    Rec.Modify(true);
                    Message(DischargedMsg, Rec.CaseNo.);
                end;
            }
        }
    }
}
