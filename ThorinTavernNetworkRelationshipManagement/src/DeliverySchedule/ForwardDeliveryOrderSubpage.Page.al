namespace Nubimancy.TavernNetwork.DeliverySchedule;

page 63052 ForwardDeliveryOrderSubpage
{
    ApplicationArea = 'Nubimancy-Distribution';
    Caption = 'Forward Delivery Orders';
    PageType = ListPart;
    SourceTable = ForwardDeliveryOrder;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(OrderNo.; Rec.OrderNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the forward delivery order number.';
                }
                field(PlannedDate; Rec.PlannedDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the planned delivery date.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the current status of this forward delivery order.';
                }
                field(CourierNo.; Rec.CourierNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the assigned Alebound Courier.';
                }
                field(EstimatedBarrels; Rec.EstimatedBarrels)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the estimated number of barrels for this delivery.';
                }
                field(RouteCode; Rec.RouteCode)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the delivery route code.';
                }
                field(ActualDeliveryDate; Rec.ActualDeliveryDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the actual delivery completion date.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CancelOrder)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Cancel Order';
                Image = Cancel;
                ToolTip = 'Cancel the selected forward delivery order.';

                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::Delivered then
                        Error(CannotCancelDeliveredErr, Rec.OrderNo.);
                    Rec.Status := Rec.Status::Cancelled;
                    Rec.Modify(true);
                end;
            }
        }
    }

    var
        CannotCancelDeliveredErr: Label 'Forward delivery order %1 has already been delivered and cannot be cancelled.', Comment = '%1 = Order No.';
}
