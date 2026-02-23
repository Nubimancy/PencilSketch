namespace Nubimancy.CaravanFestival.Consulting;

page 52056 ConsultingDeliverablesSubpage
{
    ApplicationArea = All;
    Caption = 'Deliverables';
    PageType = ListPart;
    SourceTable = "Consulting Deliverable";
    AboutTitle = 'About Consulting Deliverables';
    AboutText = 'Lists deliverables associated with the current consulting engagement. Each deliverable packages cultural, commerce, or market intelligence data for client delivery.';

    layout
    {
        area(Content)
        {
            repeater(DeliverableLines)
            {
                field(DeliverableNo; Rec.DeliverableNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the deliverable number.';
                }
                field(DeliverableType; Rec.DeliverableType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of deliverable.';
                }
                field(ContentSummary; Rec.ContentSummary)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a summary of the deliverable content.';
                }
                field(BillableHours; Rec.BillableHours)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the billable hours for this deliverable.';
                }
                field(DeliveryDate; Rec.DeliveryDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delivery date.';
                }
                field(ClientAccepted; Rec.ClientAccepted)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the client accepted this deliverable.';
                }
                field(AcceptedDate; Rec.AcceptedDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the acceptance date.';
                }
                field(SourceCityCode; Rec.SourceCityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city featured in this deliverable.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkAccepted)
            {
                ApplicationArea = All;
                Caption = 'Mark as Accepted';
                ToolTip = 'Mark the selected deliverable as accepted by the client.';
                Image = Approve;

                trigger OnAction()
                begin
                    Rec.ClientAccepted := true;
                    Rec.AcceptedDate := Today();
                    Rec.Modify(true);
                end;
            }
        }
    }
}
