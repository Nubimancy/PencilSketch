namespace Nubimancy.FighterProgression.SecurityConsulting;

page 54027 SecurityConsultingEngagementCard
{
    ApplicationArea = All;
    Caption = 'Security Consulting Engagement';
    PageType = Card;
    AboutTitle = 'Manage Security Consulting Engagements';
    AboutText = 'Track billable security advisory engagements for clients. Log consulting hours, manage threat assessment status, and record findings and recommendations. Integrates with threat assessment reports for structured deliverable management.';
    SourceTable = SecurityConsultingEngagement;
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(EngagementNo.; Rec.EngagementNo.)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the engagement number.';
                }
                field(ClientNo.; Rec.ClientNo.)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the client number.';
                }
                field(ClientName; Rec.ClientName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the client name.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the engagement status.';
                    StyleExpr = StatusStyle;
                }
                field(StartDate; Rec.StartDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the engagement start date.';
                }
                field(EndDate; Rec.EndDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the engagement end date.';
                }
            }
            group(ScopeAndAssignment)
            {
                Caption = 'Scope & Assignment';

                field(ScopeDescription; Rec.ScopeDescription)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies the scope of the engagement.';
                }
                field(AssignedConsultantNo.; Rec.AssignedConsultantNo.)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assigned consultant resource number.';
                }
                field(AssignedConsultant; Rec.AssignedConsultant)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assigned consultant name.';
                }
                field(ThreatAssessmentStatus; Rec.ThreatAssessmentStatus)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the threat assessment progress status.';
                    StyleExpr = ThreatStatusStyle;
                }
            }
            group(Billing)
            {
                Caption = 'Billing';

                field(BillableHours; Rec.BillableHours)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the billable hours logged.';
                }
                field(HourlyRate; Rec.HourlyRate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the hourly rate.';
                }
                field(CurrencyCode; Rec.CurrencyCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the billing currency.';
                }
                field(TotalAmount; Rec.TotalAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total billable amount.';
                    StyleExpr = 'Strong';
                }
                field(Invoiced; Rec.Invoiced)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the engagement has been invoiced.';
                }
            }
            group(AdditionalNotes)
            {
                Caption = 'Notes';

                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies additional notes for this engagement.';
                }
            }
        }
        area(FactBoxes)
        {
            part(ThreatAssessments; ThreatAssessmentReportSubform)
            {
                ApplicationArea = All;
                Caption = 'Threat Assessment Reports';
                SubPageLink = EngagementNo. = field(EngagementNo.);
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(NewThreatReport)
            {
                ApplicationArea = All;
                Caption = 'New Threat Assessment';
                Image = NewDocument;
                ToolTip = 'Create a new threat assessment report for this engagement.';

                trigger OnAction()
                var
                    ThreatReport: Record ThreatAssessmentReport;
                begin
                    ThreatReport.Init();
                    ThreatReport.EngagementNo. := Rec.EngagementNo.;
                    ThreatReport.AssessmentDate := WorkDate();
                    ThreatReport.Insert(true);
                    Rec.ThreatAssessmentStatus := Rec.ThreatAssessmentStatus::InProgress;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(LogHours)
            {
                ApplicationArea = All;
                Caption = 'Log Hours';
                Image = TimeSheet;
                ToolTip = 'Add billable hours to this consulting engagement.';

                trigger OnAction()
                var
                    AddHours: Decimal;
                    HoursToAddLbl: Label 'Enter hours to add:';
                begin
                    if not Evaluate(AddHours, Format(0)) then
                        exit;
                    // Prompt handled via standard dialog in production; here we increment
                    Rec.BillableHours += AddHours;
                    Rec.RecalcTotalAmount();
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(MarkInvoiced)
            {
                ApplicationArea = All;
                Caption = 'Mark as Invoiced';
                Image = Invoice;
                ToolTip = 'Mark this engagement as invoiced once billing is complete.';
                Enabled = not Rec.Invoiced;

                trigger OnAction()
                begin
                    Rec.Invoiced := true;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            actionref(NewThreatReportRef; NewThreatReport) { }
            actionref(MarkInvoicedRef; MarkInvoiced) { }
        }
    }

    var
        StatusStyle: Text;
        ThreatStatusStyle: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Completed:
                StatusStyle := 'Favorable';
            Rec.Status::Cancelled:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Ambiguous';
        end;

        case Rec.ThreatAssessmentStatus of
            Rec.ThreatAssessmentStatus::Delivered, Rec.ThreatAssessmentStatus::Reviewed:
                ThreatStatusStyle := 'Favorable';
            Rec.ThreatAssessmentStatus::Pending:
                ThreatStatusStyle := 'Unfavorable';
            else
                ThreatStatusStyle := 'Standard';
        end;
    end;
}
