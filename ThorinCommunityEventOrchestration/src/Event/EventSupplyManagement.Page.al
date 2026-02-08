namespace Nubimancy.CommunityEvent.Event;

using Nubimancy.CommunityEvent.Event;

page 64020 "Event Supply Management"
{
    Caption = 'Event Supply Management';
    PageType = Document;
    AboutTitle = 'About Event Supply Management';
    AboutText = 'Manage community event supply contracts including deliveries, staging, and profitability calculation. Plan delivery schedules and track ale quality for events throughout Nimbus.';
    SourceTable = "Event Supply Contract";
    ApplicationArea = All;
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Contract No."; Rec."Contract No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract number.';
                }
                field("Event Name"; Rec."Event Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event name.';
                }
                field("Event Type"; Rec."Event Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event type.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract status.';
                }
            }
            group(Customer)
            {
                Caption = 'Customer';
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer.';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                }
                field("Contact Person"; Rec."Contact Person")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contact person.';
                }
                field("Contact Email"; Rec."Contact Email")
                {
                    ApplicationArea = All;
                }
            }
            group(EventDetails)
            {
                Caption = 'Event Details';
                field("Event Date"; Rec."Event Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event date.';
                }
                field("Event Location Code"; Rec."Event Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event location.';
                }
                field("Event Location Name"; Rec."Event Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location name.';
                }
                field("Expected Attendance"; Rec."Expected Attendance")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies expected attendance.';
                }
                field("Special Requirements"; Rec."Special Requirements")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies special requirements.';
                    MultiLine = true;
                }
            }
            group(SupplyVolume)
            {
                Caption = 'Supply Volume';
                field("Total Barrels Contracted"; Rec."Total Barrels Contracted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies barrels contracted.';
                }
                field("Total Barrels Delivered"; Rec."Total Barrels Delivered")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies barrels delivered.';
                }
                field("Total Barrels Returned"; Rec."Total Barrels Returned")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies barrels returned.';
                }
                field("Breakage Count"; Rec."Breakage Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies breakage count.';
                }
            }
            group(Staging)
            {
                Caption = 'Staging';
                field("Staging Required Days"; Rec."Staging Required Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies staging days required.';
                }
                field("Staging Date"; Rec."Staging Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the staging date.';
                }
                field("Staging Location Code"; Rec."Staging Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the staging location.';
                }
            }
            group(Financial)
            {
                Caption = 'Financial';
                field("Contract Amount"; Rec."Contract Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract amount.';
                }
                field("Actual Revenue"; Rec."Actual Revenue")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies actual revenue.';
                }
                field("Total Costs"; Rec."Total Costs")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total costs.';
                }
                field(Profitability; Rec.Profitability)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies profitability.';
                }
            }
            part(Deliveries; "Event Supply Delivery List")
            {
                Caption = 'Deliveries';
                ApplicationArea = All;
                SubPageLink = "Contract No." = field("Contract No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(PlanDeliveries)
            {
                Caption = 'Plan Deliveries';
                ApplicationArea = All;
                ToolTip = 'Generate delivery plan from contract.';
                Image = Planning;

                trigger OnAction()
                var
                    EventPlanner: Codeunit "Event Supply Planner";
                begin
                    EventPlanner.GenerateDeliveryPlan(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(CalculateProfitability)
            {
                Caption = 'Calculate Profitability';
                ApplicationArea = All;
                ToolTip = 'Calculate event profitability.';
                Image = CalculateLines;

                trigger OnAction()
                var
                    EventPlanner: Codeunit "Event Supply Planner";
                begin
                    EventPlanner.CalculateProfitability(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(SetStaged)
            {
                Caption = 'Set Status to Staged';
                ApplicationArea = All;
                ToolTip = 'Mark event as staged.';
                Image = Approve;

                trigger OnAction()
                var
                    EventMarkedAsStagedMsg: Label 'Event %1 marked as Staged.', Comment = '%1 = Contract No.';
                begin
                    Rec.Status := Rec.Status::Staged;
                    Rec.Modify(true);
                    Message(EventMarkedAsStagedMsg, Rec."Contract No.");
                end;
            }
        }
        area(Navigation)
        {
            action(ViewSalesOrders)
            {
                Caption = 'View Sales Orders';
                ApplicationArea = All;
                ToolTip = 'View sales orders for this event.';
                Image = "Order";

                trigger OnAction()
                var
                    NavigateToSalesOrdersMsg: Label 'Navigate to sales orders for contract: %1', Comment = '%1 = Contract No.';
                begin
                    Message(NavigateToSalesOrdersMsg, Rec."Contract No.");
                end;
            }
        }
    }
}
