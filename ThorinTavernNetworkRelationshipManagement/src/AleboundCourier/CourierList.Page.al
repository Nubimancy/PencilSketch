namespace Nubimancy.TavernNetwork.AleboundCourier;

page 63041 "Courier List"
{
    ApplicationArea = All;
    Caption = 'Courier List';
    PageType = List;
    AboutTitle = 'About Alebound Couriers';
    AboutText = 'View Alebound Courier fleet with territories, certification levels, on-time delivery rates, and tavern coverage for ale delivery operations.';
    SourceTable = Resource;
    SourceTableView = where("Is Alebound Courier" = const(true));
    UsageCategory = Lists;
    CardPageId = "Courier Detail Card";
    Editable = false;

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
                    ToolTip = 'Specifies the delivery territory.';
                }
                field("Courier Certification"; Rec."Courier Certification")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the certification level.';
                }
                field("Courier On-Time Pct."; Rec."Courier On-Time Pct.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the on-time delivery rate.';
                }
                field("Taverns in Territory"; Rec."Taverns in Territory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of taverns in territory.';
                }
            }
        }
    }
}
