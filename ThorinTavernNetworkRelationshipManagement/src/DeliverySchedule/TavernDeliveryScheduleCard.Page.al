namespace Nubimancy.TavernNetwork.DeliverySchedule;

using Nubimancy.TavernNetwork.TavernProfile;

page 63050 TavernDeliveryScheduleCard
{
    ApplicationArea = 'Nubimancy-Distribution';
    Caption = 'Tavern Delivery Schedule';
    PageType = Card;
    SourceTable = TavernDeliverySchedule;
    AboutTitle = 'About Tavern Delivery Schedule';
    AboutText = 'Define a recurring delivery schedule for a tavern. The Delivery Order Generator job reads active schedules and creates Forward Delivery Orders within the configured horizon window.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(ScheduleNo.; Rec.ScheduleNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the unique identifier for this delivery schedule.';
                }
                field(TavernNo.; Rec.TavernNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the tavern customer this schedule applies to.';
                }
                field(TavernName; Rec.TavernName)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the name of the tavern.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies whether this schedule is active and will generate forward delivery orders.';
                }
            }
            group(ScheduleParameters)
            {
                Caption = 'Schedule Parameters';

                field(Frequency; Rec.Frequency)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies how often recurring deliveries are scheduled.';
                }
                field(NextScheduledDate; Rec.NextScheduledDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the date of the next planned delivery.';
                }
                field(HorizonDays; Rec.HorizonDays)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies how many days ahead to generate forward delivery orders.';
                }
                field(PreferredRouteCode; Rec.PreferredRouteCode)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the preferred delivery route code.';
                }
            }
            group(AleDetails)
            {
                Caption = 'Ale Details';

                field(AleTypesCovered; Rec.AleTypesCovered)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the ale categories or item codes covered by this schedule.';
                    MultiLine = true;
                }
                field(EstimatedBarrelsPerDelivery; Rec.EstimatedBarrelsPerDelivery)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the typical number of barrels per delivery run.';
                }
            }
            group(NotesGroup)
            {
                Caption = 'Notes';

                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies any additional notes or special instructions for this schedule.';
                    MultiLine = true;
                }
            }
            part(ForwardOrders; ForwardDeliveryOrderSubpage)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Forward Delivery Orders';
                SubPageLink = ScheduleNo. = field(ScheduleNo.);
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(GenerateOrders)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Generate Forward Orders';
                Image = CreateMovement;
                ToolTip = 'Run the Delivery Order Generator for this schedule to create forward delivery orders within the configured horizon.';

                trigger OnAction()
                var
                    Generator: Codeunit DeliveryOrderGenerator;
                    Schedule: Record TavernDeliverySchedule;
                begin
                    Schedule := Rec;
                    Generator.GenerateOrdersForSchedule(Schedule);
                    Rec := Schedule;
                    CurrPage.Update(false);
                    Message(OrdersGeneratedMsg);
                end;
            }
        }
        area(Navigation)
        {
            action(TavernProfile)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Tavern Profile';
                Image = Customer;
                RunObject = page TavernProfileCard;
                RunPageLink = "No." = field(TavernNo.);
                ToolTip = 'Open the full tavern profile card for this tavern.';
            }
        }
    }

    var
        OrdersGeneratedMsg: Label 'Forward delivery orders have been generated for this schedule.';
}
