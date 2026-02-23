namespace Nubimancy.CaravanFestival.Consulting;

page 52055 ConsultingEngagementCard
{
    ApplicationArea = All;
    Caption = 'Consulting Engagement Card';
    PageType = Card;
    SourceTable = "Consulting Engagement";
    AboutTitle = 'About Cultural Commerce Consulting';
    AboutText = 'Manage cultural commerce consulting engagements for clients. Track engagement type, assigned consultant, billable hours, and deliverables packaged from cultural and market intelligence data.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(EngagementNo; Rec.EngagementNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique engagement number.';
                }
                field(ClientNo; Rec.ClientNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the client for this engagement.';
                }
                field(EngagementType; Rec.EngagementType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of consulting engagement.';
                }
                field(AssignedConsultant; Rec.AssignedConsultant)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assigned consultant.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current engagement status.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the engagement scope and objectives.';
                    MultiLine = true;
                }
            }
            group(Billing)
            {
                Caption = 'Billing';

                field(HourlyRate; Rec.HourlyRate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the agreed hourly billing rate.';
                }
                field(TotalBillableHours; Rec.TotalBillableHours)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total billable hours logged.';
                }
                field(Invoiced; Rec.Invoiced)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this engagement has been invoiced.';
                }
            }
            group(Timeline)
            {
                Caption = 'Timeline';

                field(StartDate; Rec.StartDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the engagement start date.';
                }
                field(ExpectedEndDate; Rec.ExpectedEndDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected completion date.';
                }
                field(CompletedDate; Rec.CompletedDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the engagement was completed.';
                }
            }
            part(Deliverables; "Consulting Deliverables Subpage")
            {
                ApplicationArea = All;
                Caption = 'Deliverables';
                SubPageLink = EngagementNo = field(EngagementNo);
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(StartEngagement)
            {
                ApplicationArea = All;
                Caption = 'Start Engagement';
                ToolTip = 'Move this engagement to In Progress status.';
                Image = Start;
                Enabled = Rec.Status = Rec.Status::Open;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::InProgress;
                    Rec.Modify(true);
                end;
            }
            action(CompleteEngagement)
            {
                ApplicationArea = All;
                Caption = 'Complete';
                ToolTip = 'Mark this engagement as completed.';
                Image = Completed;
                Enabled = Rec.Status = Rec.Status::InProgress;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Completed;
                    Rec.CompletedDate := Today();
                    Rec.Modify(true);
                end;
            }
            action(ExportBilling)
            {
                ApplicationArea = All;
                Caption = 'Export Billing';
                ToolTip = 'Run the billing export for this engagement.';
                Image = Export;

                trigger OnAction()
                var
                    BillingExport: Codeunit "ConsultingBillingExport";
                begin
                    BillingExport.ExportEngagement(Rec.EngagementNo);
                end;
            }
        }
        area(Navigation)
        {
            action(ViewDeliverables)
            {
                ApplicationArea = All;
                Caption = 'Deliverables';
                ToolTip = 'View all deliverables for this engagement.';
                Image = List;
                RunObject = Page "Consulting Deliverables Subpage";
                RunPageLink = EngagementNo = field(EngagementNo);
            }
        }
        area(Promoted)
        {
            actionref(StartEngagement_Promoted; StartEngagement)
            {
            }
            actionref(CompleteEngagement_Promoted; CompleteEngagement)
            {
            }
            actionref(ExportBilling_Promoted; ExportBilling)
            {
            }
        }
    }
}
