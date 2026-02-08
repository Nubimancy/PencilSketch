namespace Nubimancy.TavernNetwork.AleboundCourier;

page 63040 "Alebound Courier Management"
{
    ApplicationArea = All;
    Caption = 'Alebound Courier Management';
    PageType = List;
    AboutTitle = 'About Alebound Courier Management';
    AboutText = 'Manage Alebound Couriers with territories, certification levels, tavern assignments, route optimization, on-time delivery rates, and cross-training with Bran Caravan Captains.';
    SourceTable = Resource;
    SourceTableView = where("Is Alebound Courier" = const(true));
    UsageCategory = Lists;
    CardPageId = "Courier Detail Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the courier resource number.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the courier.';
                }
                field("Courier Territory"; Rec."Courier Territory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delivery territory assigned to this courier.';
                }
                field("Courier Certification"; Rec."Courier Certification")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the certification level.';
                }
                field("Taverns in Territory"; Rec."Taverns in Territory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of taverns in territory.';
                }
                field("Avg. Route Length (Miles)"; Rec."Avg. Route Length (Miles)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average route length.';
                }
                field("Courier On-Time Pct."; Rec."Courier On-Time Pct.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the on-time delivery rate.';
                }
                field("Cross-Trained Caravan"; Rec."Cross-Trained Caravan")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if cross-trained with Bran Caravan Captains.';
                }
                field("Base Pay Rate"; Rec."Base Pay Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the base pay rate.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OptimizeRoutes)
            {
                ApplicationArea = All;
                Caption = 'Optimize Routes';
                Image = CalculateLines;
                ToolTip = 'Run the courier route optimizer to analyze territory balance.';

                trigger OnAction()
                var
                    Optimizer: Codeunit "Courier Route Optimizer";
                begin
                    Optimizer.AnalyzeTerritoryBalance();
                    Message(OptimizationCompleteMsg);
                end;
            }
            action(IdentifySharedRoutes)
            {
                ApplicationArea = All;
                Caption = 'Identify Shared Routes';
                Image = Intercompany;
                ToolTip = 'Identify shared route opportunities with Bran Caravan Captains.';

                trigger OnAction()
                var
                    Optimizer: Codeunit "Courier Route Optimizer";
                begin
                    Optimizer.IdentifySharedRoutes();
                end;
            }
        }
    }

    var
        OptimizationCompleteMsg: Label 'Route optimization analysis completed.';
}
