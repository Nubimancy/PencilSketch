namespace Nubimancy.MultiPlanar.Integration;

using Nubimancy.MultiPlanar.Foundation;
using Nubimancy.MultiPlanar.Scheduling;

page 59007 "Production Demand Planner"
{
    Caption = 'Production Demand Planner';
    PageType = List;
    SourceTable = "Temporal Schedule";
    ApplicationArea = All;
    UsageCategory = Lists;
    AboutTitle = 'Plan dimensional production schedules';
    AboutText = 'Plan production orders across dimensional work centers, optimize time acceleration for rush orders, and schedule finished goods transfers from pocket dimensions to shop locations.';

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
                field("Dimensional Work Center"; Rec."Dimensional Work Center")
                {
                    Caption = 'Dimensional Work Center';
                    ToolTip = 'Specifies the work center.';
                    ApplicationArea = All;
                }
                field("Dimension Days Required"; Rec."Dimension Days Required")
                {
                    Caption = 'Dimension Days Required';
                    ToolTip = 'Specifies dimension days.';
                    ApplicationArea = All;
                }
                field("Real World Days Required"; Rec."Real World Days Required")
                {
                    Caption = 'Real World Days Required';
                    ToolTip = 'Specifies real-world days.';
                    ApplicationArea = All;
                }
                field("Real World Start Date"; Rec."Real World Start Date")
                {
                    Caption = 'Real World Start Date';
                    ToolTip = 'Specifies the start date.';
                    ApplicationArea = All;
                }
                field("Real World End Date"; Rec."Real World End Date")
                {
                    Caption = 'Real World End Date';
                    ToolTip = 'Specifies the end date.';
                    ApplicationArea = All;
                }
                field("Is Rush Order"; Rec."Is Rush Order")
                {
                    Caption = 'Is Rush Order';
                    ToolTip = 'Specifies if rush.';
                    ApplicationArea = All;
                }
                field("Is Completed"; Rec."Is Completed")
                {
                    Caption = 'Is Completed';
                    ToolTip = 'Specifies if completed.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ScheduleTransfer)
            {
                Caption = 'Schedule Finished Goods Transfer';
                ToolTip = 'Schedule transfer of completed goods to a shop location.';
                ApplicationArea = All;
                Image = TransferOrder;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ShopIntegration: Codeunit "Production Shop Integration";
                begin
                    ShopIntegration.ScheduleFinishedGoodsTransfer(
                        Rec."Production Order No.", '', Rec."Dimensional Work Center", '');
                end;
            }
            action(FindBestWorkCenter)
            {
                Caption = 'Suggest Optimal Work Center';
                ToolTip = 'Find the best dimensional work center for the required production time.';
                ApplicationArea = All;
                Image = Suggest;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ShopIntegration: Codeunit "Production Shop Integration";
                    BestWC: Code[20];
                begin
                    BestWC := ShopIntegration.SuggestOptimalWorkCenter(Rec."Dimension Days Required", Rec."Real World Days Required");
                    if BestWC <> '' then
                        Message(SuggestedWorkCenterLbl, BestWC)
                    else
                        Message(NoWorkCenterFoundLbl);
                end;
            }
        }
    }

    var
        SuggestedWorkCenterLbl: Label 'Suggested optimal work center: %1', Comment = '%1 = Work Center Code';
        NoWorkCenterFoundLbl: Label 'No suitable work center found for the required timeline.';
}
