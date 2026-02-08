namespace Nubimancy.TavernNetwork.AleboundCourier;

page 63042 "Courier Detail Card"
{
    ApplicationArea = All;
    Caption = 'Courier Detail Card';
    PageType = Card;
    AboutTitle = 'About Courier Details';
    AboutText = 'Manage courier details including territory assignments, certification level, tavern coverage, average route length, on-time delivery rates, cross-training status, and performance history.';
    SourceTable = Resource;
    SourceTableView = where("Is Alebound Courier" = const(true));

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
                field("Taverns in Territory"; Rec."Taverns in Territory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of taverns in territory.';
                }
                field("Avg. Route Length (Miles)"; Rec."Avg. Route Length (Miles)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average route length in miles.';
                }
            }
            group(Performance)
            {
                Caption = 'Performance';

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
            }
            group(Compensation)
            {
                Caption = 'Compensation';

                field("Base Pay Rate"; Rec."Base Pay Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the base pay rate.';
                }
            }
            part(PerformanceHistory; "Courier Perf. Subpage")
            {
                ApplicationArea = All;
                Caption = 'Performance History';
                SubPageLink = "Resource No." = field("No.");
            }
        }
    }
}
