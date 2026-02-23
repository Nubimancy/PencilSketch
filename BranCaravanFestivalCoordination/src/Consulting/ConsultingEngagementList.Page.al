namespace Nubimancy.CaravanFestival.Consulting;

page 52057 ConsultingEngagementList
{
    ApplicationArea = All;
    Caption = 'Consulting Engagements';
    PageType = List;
    SourceTable = "Consulting Engagement";
    CardPageId = "Consulting Engagement Card";
    AboutTitle = 'About Consulting Engagements';
    AboutText = 'Browse all cultural commerce consulting engagements. Track billable hours, deliverables, and status across all client engagements.';

    layout
    {
        area(Content)
        {
            repeater(EngagementLines)
            {
                field(EngagementNo; Rec.EngagementNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the engagement number.';
                }
                field(ClientNo; Rec.ClientNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the client.';
                }
                field(EngagementType; Rec.EngagementType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the engagement type.';
                }
                field(AssignedConsultant; Rec.AssignedConsultant)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assigned consultant.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the engagement status.';
                }
                field(TotalBillableHours; Rec.TotalBillableHours)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total billable hours.';
                }
                field(HourlyRate; Rec.HourlyRate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the hourly rate.';
                }
                field(Invoiced; Rec.Invoiced)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the engagement has been invoiced.';
                }
                field(StartDate; Rec.StartDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date.';
                }
                field(ExpectedEndDate; Rec.ExpectedEndDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected end date.';
                }
            }
        }
        area(FactBoxes)
        {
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
            action(NewEngagement)
            {
                ApplicationArea = All;
                Caption = 'New Engagement';
                ToolTip = 'Create a new consulting engagement.';
                Image = New;
                RunObject = Page "Consulting Engagement Card";
                RunPageMode = Create;
            }
        }
        area(Promoted)
        {
            actionref(NewEngagement_Promoted; NewEngagement)
            {
            }
        }
    }
}
